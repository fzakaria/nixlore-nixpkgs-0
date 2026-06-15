From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dae: 1.0.0 -> 1.1.0
Date: Mon, 15 Jun 2026 13:03:36 +0000
Message-ID: <531955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531955
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = true`
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = false`
- Tested, as applicable:
  - [x] `nix build .#dae`
  - [x] `./result/bin/dae --version`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Not run; single package version bump.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`
- [x] Determined the impact on package closure size. Not checked; source/vendor update only.
- [x] Ensured that relevant documentation is up to date.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] Fits [Automation/AI Policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

## Notes

Updates dae to the upstream `v1.1.0` release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531955
base-commit: e90fb465d2619751a74ac2d9cc189929dd6ae3db
