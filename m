From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nicotine-plus: 3.3.10 -> 3.3.11
Date: Wed, 21 Oct 2026 23:45:18 +0000
Message-ID: <567064.c6329087514@nixpkgs.nixlore.dev>
In-Reply-To: <567064@nixpkgs.nixlore.dev>
References: <567064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567064#issuecomment-6329087514
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567064`
Commit: [`d5bd46fb86e3516da9fb5b536e844c3821608ce6`](https://github.com/NixOS/nixpkgs/commit/d5bd46fb86e3516da9fb5b536e844c3821608ce6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5bd46fb86e3516da9fb5b536e844c3821608ce6..pull/567064/head))
Merge: [`1e0348f296ece36a4821b82c885fcb88a351b06c`](https://github.com/NixOS/nixpkgs/commit/1e0348f296ece36a4821b82c885fcb88a351b06c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39694990022/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7sr84nvqzvlnj05aasgsfck9ilgshmlm-nicotine-plus-3.3.11 \
  /nix/store/ql1agis2q8ma6w9bp4b583a281hd2kb4-nicotine-plus-3.3.11-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9m9d3i0747irr8n2yrjq1h24i7ln387-nicotine-plus-3.3.11-dist \
  /nix/store/7ypsbz861bd52xp7fyn5907qs5vcfyjq-nicotine-plus-3.3.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/025radf35h776afvyssdyvbcjpg74713-nicotine-plus-3.3.11 \
  /nix/store/7l6ih66gyx7qhmg0gcf4g6ggvj5cfiic-nicotine-plus-3.3.11-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nicotine-plus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nicotine-plus

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nicotine-plus
