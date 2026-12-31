SOURCE := sym5_fano_family
# toolchain/ holds only the flake files, so Nix does not copy the paper into its store.
SHELL_ENV ?= nix develop "path:$(CURDIR)/toolchain\#manuscript" -c

.PHONY: all manuscript check release-check
all: manuscript
manuscript:
	$(SHELL_ENV) python3 verification/check-manuscript.py --update
check:
	$(SHELL_ENV) python3 verification/check-manuscript.py
release-check: check
	$(SHELL_ENV) bash verification/replay.sh --check
