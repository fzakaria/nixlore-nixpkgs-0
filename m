From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.electrolux-group-developer-sdk: 0.7.0 -> 0.7.1
Date: Sat, 28 Nov 2026 02:55:43 +0000
Message-ID: <594410.c7232683751@nixpkgs.nixlore.dev>
In-Reply-To: <594410@nixpkgs.nixlore.dev>
References: <594410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594410#issuecomment-7232683751
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594410`
Commit: [`fe23c4d2db8baf80838e827b84092eb796d23a54`](https://github.com/NixOS/nixpkgs/commit/fe23c4d2db8baf80838e827b84092eb796d23a54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe23c4d2db8baf80838e827b84092eb796d23a54..pull/594410/head))
Merge: [`5d6a51f1f3e98ca5c87d52ae4deff38827f24265`](https://github.com/NixOS/nixpkgs/commit/5d6a51f1f3e98ca5c87d52ae4deff38827f24265)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099572229/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hwmh6mfdfiyjsrbknv5m1x8xyacwz42l-python3.13-electrolux-group-developer-sdk-0.7.1 \
  /nix/store/ydrm9g2z48ckxywy6iy39gjhsgb7bb6w-python3.13-electrolux-group-developer-sdk-0.7.1-dist \
  /nix/store/zwhpjwc132p3dflf4p8prqm70rxn1w41-python3.14-electrolux-group-developer-sdk-0.7.1 \
  /nix/store/sx29cpzag73ayn2n3hzydrmg3pdfp2x0-python3.14-electrolux-group-developer-sdk-0.7.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f04m040mn11fynp8bykbjybbki2vfpjm-python3.13-electrolux-group-developer-sdk-0.7.1-dist \
  /nix/store/xw923aga580fdqk8f7m7y1x8a95i1a8v-python3.14-electrolux-group-developer-sdk-0.7.1 \
  /nix/store/bhj2l4xvnva6mcrxkw0f9mvrffpsxkhn-python3.14-electrolux-group-developer-sdk-0.7.1-dist \
  /nix/store/4898lipynw2prw9p2v94n3g9f5a9g0a1-python3.13-electrolux-group-developer-sdk-0.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7bk4hzrrarkh1q6g21g38pm6gy1j6042-python3.14-electrolux-group-developer-sdk-0.7.1 \
  /nix/store/z1aiy18m6g5jdvcck2cyqd7z8n7l75rg-python3.14-electrolux-group-developer-sdk-0.7.1-dist \
  /nix/store/gp8sbd8if5yfj8bmj8jw3nzzjryikagp-python3.13-electrolux-group-developer-sdk-0.7.1 \
  /nix/store/5kr17hd8kb4x537fjzgyin86x702f8bm-python3.13-electrolux-group-developer-sdk-0.7.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.electrolux-group-developer-sdk
- python314Packages.electrolux-group-developer-sdk

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.electrolux-group-developer-sdk
- python313Packages.electrolux-group-developer-sdk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.electrolux-group-developer-sdk
- python314Packages.electrolux-group-developer-sdk
