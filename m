From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 26.9.27 -> 26.10.30
Date: Tue, 03 Nov 2026 10:27:13 +0000
Message-ID: <581274.c6601150850@nixpkgs.nixlore.dev>
In-Reply-To: <581274@nixpkgs.nixlore.dev>
References: <581274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581274#issuecomment-6601150850
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581274`
Commit: [`e95f5a6b51583fd2709c8ee3a5adc255246bad32`](https://github.com/NixOS/nixpkgs/commit/e95f5a6b51583fd2709c8ee3a5adc255246bad32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e95f5a6b51583fd2709c8ee3a5adc255246bad32..pull/581274/head))
Merge: [`839d750bd933e92ae3f6651ca269794a7ab13cac`](https://github.com/NixOS/nixpkgs/commit/839d750bd933e92ae3f6651ca269794a7ab13cac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41617550560/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vgkmwq01bqmxqlz03kf1alyy5amf01qq-shotcut-26.10.30
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bjflkbpdaqalrq6fpfbqpd6vyw6sxsaj-shotcut-26.10.30
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7nwk9msh5riiq2nrh4lgcgr2ina8nj9k-shotcut-26.10.30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shotcut

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shotcut

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shotcut
