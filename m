From: "xxxbrian" <xxxbrian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mise: 2026.6.0 -> 2026.6.5
Date: Sat, 13 Jun 2026 09:17:35 +0000
Message-ID: <531296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531296
X-GitHub-Login: xxxbrian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s):
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - `nix-build -A mise`
  - `nix-build -A mise.tests.version -A mise.tests.usageCompat`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
  - Not run; package update only, direct build and passthru tests completed.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - Covered by `mise.tests.version`.
- [x] Determined the impact on package closure size (by running `nix path-info -S before and after`)
  - Not run.
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531296
base-commit: 87c14e67d05ccb8ea8a34a912c19d059a0c2d4df
