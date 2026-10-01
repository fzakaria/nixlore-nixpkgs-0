From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.12.0 -> 17.12.2
Date: Thu, 01 Oct 2026 07:24:25 +0000
Message-ID: <568881.c5926734880@nixpkgs.nixlore.dev>
In-Reply-To: <568881@nixpkgs.nixlore.dev>
References: <568881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568881#issuecomment-5926734880
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568881`
Commit: [`064040ee1cea6ccc713cffd428892d77b8a2b26f`](https://github.com/NixOS/nixpkgs/commit/064040ee1cea6ccc713cffd428892d77b8a2b26f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/064040ee1cea6ccc713cffd428892d77b8a2b26f..pull/568881/head))
Merge: [`7ab6795e924f80f986c80d57afd977a588c68322`](https://github.com/NixOS/nixpkgs/commit/7ab6795e924f80f986c80d57afd977a588c68322)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/36829290436/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/byqlqmf2ryjb76a8pc2wlm2q2hhsk3ap-topgrade-17.12.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/c7l08064fscg542x9bqyvkiqvaj80q1g-topgrade-17.12.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/x20ych998yax38xmlz47kkaj9x5l4yv4-topgrade-17.12.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
