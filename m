From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylamarzocco: 2.4.4 -> 2.5.2
Date: Wed, 21 Oct 2026 07:52:12 +0000
Message-ID: <570471.c6310932328@nixpkgs.nixlore.dev>
In-Reply-To: <570471@nixpkgs.nixlore.dev>
References: <570471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570471#issuecomment-6310932328
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570471`
Commit: [`e5e5ccc96725af0cdbfa1b0811f84d31dce37270`](https://github.com/NixOS/nixpkgs/commit/e5e5ccc96725af0cdbfa1b0811f84d31dce37270) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5e5ccc96725af0cdbfa1b0811f84d31dce37270..pull/570471/head))
Merge: [`87dab44eee4a0c80195770d7f6696acdb37fcb87`](https://github.com/NixOS/nixpkgs/commit/87dab44eee4a0c80195770d7f6696acdb37fcb87)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39564471701/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5h24f7inyzixysi9i4gn0djaw5c8pzvl-python3.13-pylamarzocco-2.5.2 \
  /nix/store/skr808kmfmn6q9ls1033q3i6pg599k7y-python3.14-pylamarzocco-2.5.2-dist \
  /nix/store/9kxkjn56b5dj4ly80czdyrf1z75wc8k6-python3.13-pylamarzocco-2.5.2-dist \
  /nix/store/bhlwlicj8cfd7jwskals9f6masjl9gky-python3.14-pylamarzocco-2.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mxz32dw548nsfnsmvhjpbk94c01di0yn-python3.13-pylamarzocco-2.5.2-dist \
  /nix/store/3k5g37k7slnxmrl83fjhw58wk5swdwif-python3.14-pylamarzocco-2.5.2 \
  /nix/store/z5ckdyyw37shx32mci7ih3ap43ksvszk-python3.14-pylamarzocco-2.5.2-dist \
  /nix/store/rr8wf1v7l2mik1c22vkxslaq1f31k1cb-python3.13-pylamarzocco-2.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8zv7svagk3gm22zr6whmbxm01alk4rv8-python3.13-pylamarzocco-2.5.2 \
  /nix/store/vjvabgb80bvmblxq5ygp7yqymqh56b7c-python3.14-pylamarzocco-2.5.2 \
  /nix/store/2qibq0ckvzd505smgv86iax3za7h5lch-python3.13-pylamarzocco-2.5.2-dist \
  /nix/store/j4g7xslwshhf004ickgg4lbm6vr71sl1-python3.14-pylamarzocco-2.5.2-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.lamarzocco

  :white_check_mark: 2 packages built:

- python313Packages.pylamarzocco
- python314Packages.pylamarzocco

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.lamarzocco

  :white_check_mark: 2 packages built:

- python314Packages.pylamarzocco
- python313Packages.pylamarzocco

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pylamarzocco
- python314Packages.pylamarzocco
