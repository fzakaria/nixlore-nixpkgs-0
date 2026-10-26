From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 26 Oct 2026 13:49:05 +0000
Message-ID: <566901.c6417633693@nixpkgs.nixlore.dev>
In-Reply-To: <566901@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#issuecomment-6417633693
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 566901`
Commit: [`e6dfba8a8c8e5467efc80b77fde17f3e4142ef0a`](https://github.com/NixOS/nixpkgs/commit/e6dfba8a8c8e5467efc80b77fde17f3e4142ef0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6dfba8a8c8e5467efc80b77fde17f3e4142ef0a..pull/566901/head))
Merge: [`a21273491fdb48581bd285ae2ccc000611076f63`](https://github.com/NixOS/nixpkgs/commit/a21273491fdb48581bd285ae2ccc000611076f63)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/40329005660/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 2 packages failed to build:

- glances
- sh4d0wup
:white_check_mark: 15 packages built:

- ansible-builder
- apx-gui
- buildah
- containers-shortnames
- krunvm
- netavark
- apx
- ansible-navigator
- podman
- out-of-tree
- python314Packages.ansible-builder
- python313Packages.ansible-builder
- ramalama
- snouty
- podman-desktop

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 2 packages failed to build:

- glances
- sh4d0wup
:white_check_mark: 15 packages built:

- ansible-builder
- apx-gui
- buildah
- containers-shortnames
- krunvm
- netavark
- apx
- podman
- out-of-tree
- ansible-navigator
- python314Packages.ansible-builder
- podman-desktop
- snouty
- python313Packages.ansible-builder
- ramalama

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- ramalama
- sh4d0wup
:white_check_mark: 9 packages built:

- ansible-builder
- ansible-navigator
- containers-shortnames
- out-of-tree
- podman
- podman-desktop
- python313Packages.ansible-builder
- python314Packages.ansible-builder
- snouty
