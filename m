From: "3nd3r1" <3nd3r1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kubin: init at 0.1.0
Date: Fri, 27 Nov 2026 12:49:09 +0000
Message-ID: <594083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594083
X-GitHub-Login: 3nd3r1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds [`kubin`](https://github.com/3nd3r1/kubin), a CLI that captures a broken Kubernetes cluster into a redacted snapshot and uploads it to a kubin server so it can be shared as a link.

- Adds `_3nd3r1` to `maintainers/maintainer-list.nix`
- Adds `pkgs/by-name/ku/kubin/package.nix` using `buildGoModule` with `modRoot = "cli"`, sandbox tests enabled, shell completions (bash, fish, zsh), and `versionCheckHook`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is sandboxing enabled in `nix.conf`? (N/A, built on x86_64-linux with sandboxing)
- [x] Tested, as applicable:
  - [x] All unit tests pass in `checkPhase`
  - [x] `versionCheckHook` passes (`kubin --version` prints `kubin v0.1.0 (commit none)`)
  - [x] Shell completions generated for bash, fish, and zsh
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/by-name/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md), and `nixfmt --check`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594083
base-commit: aad01069bdb9c54a7cae6bb24abe4c3a7972911a
