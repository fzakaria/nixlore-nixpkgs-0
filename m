From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-manifest: disable failing tests, modernize with finalAttrs
Date: Thu, 03 Sep 2026 17:04:59 +0000
Message-ID: <559589.c5529252344@nixpkgs.nixlore.dev>
In-Reply-To: <559589@nixpkgs.nixlore.dev>
References: <559589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559589#issuecomment-5529252344
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#559589](https://github.com/NixOS/nixpkgs/pull/559589)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 559589`
Commit: [`0509e6651dad75fac0bcc66a55e8f8d695e21bb1`](https://github.com/NixOS/nixpkgs/commit/0509e6651dad75fac0bcc66a55e8f8d695e21bb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0509e6651dad75fac0bcc66a55e8f8d695e21bb1..pull/559589/head))
Merge: [`e6694fe7ce3743f4dcd098072e1cabe855dec4de`](https://github.com/NixOS/nixpkgs/commit/e6694fe7ce3743f4dcd098072e1cabe855dec4de)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33781764900/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/3nha7jyqlwl6rg2a60s46qpydwq5h8r7-python3.13-check-manifest-0.51 \
  /nix/store/b0w3gpcbn8qd0mwxr1m2dx758i0hsv77-python3.13-check-manifest-0.51-dist \
  /nix/store/a0kqr5g4yb9spqaagk2l7jnqqc0x8y3w-python3.14-check-manifest-0.51-dist \
  /nix/store/hzvlr0x4pb0ya4pxb1q2grqmdayvphl1-python3.14-check-manifest-0.51
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/76fap45g4ahxm4vgqjj4zg5k97mv6w4g-python3.14-check-manifest-0.51 \
  /nix/store/zzlximbvkb9snidncnm6gd33w0xn81ac-python3.13-check-manifest-0.51-dist \
  /nix/store/xpmix9zpx291xcw4hjds6a5hpr4gpw41-python3.13-check-manifest-0.51 \
  /nix/store/jm5fhkq7g0g0dj6khmxxcvgcz9vd8w1p-python3.14-check-manifest-0.51-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/jz84n4p1zfhmz56maj900237z81n0g4j-python3.13-check-manifest-0.51-dist \
  /nix/store/fwy84ig039kp2k68hlprq67a64x5dd0s-python3.14-check-manifest-0.51 \
  /nix/store/m70mmdd0yac6lxddaxzyy2abnmb145k6-python3.13-check-manifest-0.51 \
  /nix/store/8djaj14gh93fwiygszs04j4abrhqlmb7-python3.14-check-manifest-0.51-dist
```
---
### `x86_64-linux`

  :x: 1 package still failing to build (also failed on master):

- devpi-client

  :white_check_mark: 2 packages built:

- python313Packages.check-manifest
- python314Packages.check-manifest

---
### `aarch64-linux`

  :x: 1 package still failing to build (also failed on master):

- devpi-client

  :white_check_mark: 2 packages built:

- python313Packages.check-manifest
- python314Packages.check-manifest

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on master):

- devpi-client

  :white_check_mark: 2 packages built:

- python313Packages.check-manifest
- python314Packages.check-manifest
