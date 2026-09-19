From: "vkluna" <vkluna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] init: uxn2 and uxncli at 1.0-unstable
Date: Sat, 19 Sep 2026 04:00:07 +0000
Message-ID: <564777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564777
X-GitHub-Login: vkluna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Added https://git.sr.ht/~rabbits/uxncli and https://git.sr.ht/~rabbits/uxn2 and myself as a maintainer for these packages.

The [old uxn package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ux/uxn/package.nix#L69) is very outdated, I'd advocate to delete since it references repos that don't even exist anymore. `uxn2` would be the replacement to uxnemu and `uxnasm` doesn't really have an updated equivalent.

- Built on platform:
  - [x] x86_64-linux
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564777
base-commit: d65dd35cf7eb5466a1e5b09674de7f82a795c5fd
