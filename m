From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-chainmap: 0.1.3 -> 0.2.0
Date: Mon, 08 Jun 2026 05:37:01 +0000
Message-ID: <529383.c4645753286@nixpkgs.nixlore.dev>
In-Reply-To: <529383@nixpkgs.nixlore.dev>
References: <529383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529383#issuecomment-4645753286
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529383`
Commit: [`f4c66768c8e91d1c5b143b206139917dca133b78`](https://github.com/NixOS/nixpkgs/commit/f4c66768c8e91d1c5b143b206139917dca133b78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4c66768c8e91d1c5b143b206139917dca133b78..pull/529383/head))
Merge: [`3e573ba76b7342b3b9a6463519423b47336e5168`](https://github.com/NixOS/nixpkgs/commit/3e573ba76b7342b3b9a6463519423b47336e5168)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27118049268

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529383-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/292jm30162i00aaa5z6sjmxsg18yxkkh-python3.13-deep-chainmap-0.2.0 \
  /nix/store/9lilg6j4a464d74989wpcnc0c9qxpgpd-python3.13-deep-chainmap-0.2.0-dist \
  /nix/store/6lxkm35s72psdni9az870dyihrf90wkr-python3.14-deep-chainmap-0.2.0 \
  /nix/store/4ix97dymfjvxyfs34kx7zd1ybhk9nra9-python3.14-deep-chainmap-0.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529383-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/w602awnp29arfv96ql6f3wicqxq0ikmz-python3.13-deep-chainmap-0.2.0 \
  /nix/store/washx64k4xzqnyhi71ngyzpqf5mk418m-python3.13-deep-chainmap-0.2.0-dist \
  /nix/store/bs6m68p37knkdz87vghfjhc275l1xza9-python3.14-deep-chainmap-0.2.0 \
  /nix/store/4x5588gg76l36kzq6n47wdsxb35m8cfk-python3.14-deep-chainmap-0.2.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529383-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ssg1aiqbzp5hxnpgafi45gi2cgw2pvm8-python3.13-deep-chainmap-0.2.0 \
  /nix/store/jcvrslhhhryz9m9g880kick5n6717vl5-python3.13-deep-chainmap-0.2.0-dist \
  /nix/store/0dwhdmf06r1fk6f6g013jhcgqmy8dhnm-python3.14-deep-chainmap-0.2.0 \
  /nix/store/bg10fna0ja4k5j2qd4yd6kk40x4lyxzn-python3.14-deep-chainmap-0.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529383-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fp9sgssww885r8vc32963pyjzs8xczfi-python3.13-deep-chainmap-0.2.0 \
  /nix/store/z5zc1f6wg02ha2d1l4cgysxh9b870fwc-python3.13-deep-chainmap-0.2.0-dist \
  /nix/store/648baqk821cjg66hkdj5ymax6x9ys68f-python3.14-deep-chainmap-0.2.0 \
  /nix/store/097mfg7ddndzdn8rbczn656sihbcdnql-python3.14-deep-chainmap-0.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.deep-chainmap
- python314Packages.deep-chainmap

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.deep-chainmap
- python314Packages.deep-chainmap

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.deep-chainmap
- python314Packages.deep-chainmap

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.deep-chainmap
- python314Packages.deep-chainmap
