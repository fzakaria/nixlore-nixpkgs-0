From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrunfw: 5.5.0 -> 5.6.2, enable darwin support, add maintainer quinneden
Date: Fri, 25 Sep 2026 20:12:28 +0000
Message-ID: <566929.c5838890871@nixpkgs.nixlore.dev>
In-Reply-To: <566929@nixpkgs.nixlore.dev>
References: <566929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566929#issuecomment-5838890871
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 566929`
Commit: [`f253937bf4e97446994163f9128464fed2deb40e`](https://github.com/NixOS/nixpkgs/commit/f253937bf4e97446994163f9128464fed2deb40e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f253937bf4e97446994163f9128464fed2deb40e..pull/566929/head))
Merge: [`4c4ea915e67fa86abda50eafae809b270363b483`](https://github.com/NixOS/nixpkgs/commit/4c4ea915e67fa86abda50eafae809b270363b483)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/36179783831/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- glances

  :white_check_mark: 23 packages built:

- apx
- ansible-builder
- buildah
- cri-o
- crun
- apx-gui
- ansible-navigator
- hci
- krunvm
- libkrun
- libkrun-sev
- libkrun-tdx
- libkrunfw
- hercules-ci-agent
- muvm
- podman
- out-of-tree
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- snouty
- python313Packages.ansible-builder
- podman-desktop

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- glances
- snouty

  :white_check_mark: 20 packages built:

- apx
- ansible-builder
- buildah
- cri-o
- crun
- ansible-navigator
- apx-gui
- krunvm
- libkrun
- libkrunfw
- hci
- hercules-ci-agent
- podman
- out-of-tree
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- muvm
- python313Packages.ansible-builder

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- libkrunfw
