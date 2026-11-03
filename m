From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unftp: 0.15.2 -> 0.16.0
Date: Tue, 03 Nov 2026 07:30:06 +0000
Message-ID: <581935.c6597960471@nixpkgs.nixlore.dev>
In-Reply-To: <581935@nixpkgs.nixlore.dev>
References: <581935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581935#issuecomment-6597960471
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581935`
Commit: [`e18733bf1956319a7f3d2c88ff08c22b5bdebe67`](https://github.com/NixOS/nixpkgs/commit/e18733bf1956319a7f3d2c88ff08c22b5bdebe67) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e18733bf1956319a7f3d2c88ff08c22b5bdebe67..pull/581935/head))
Merge: [`f0bee9154e969cebd0e1f036c12275263c4e846b`](https://github.com/NixOS/nixpkgs/commit/f0bee9154e969cebd0e1f036c12275263c4e846b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41594663064/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cz19m0j39ch612x33bm8m8m3pi663s81-unftp-0.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wm5sdvbys07pnvn9s2pkm5w6698wh449-unftp-0.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y672m0xsi61c8ndwgb9gcxpcpi5mhmaw-unftp-0.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unftp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unftp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unftp
