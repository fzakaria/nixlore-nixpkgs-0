From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meshcore-cli: 1.6.9 -> 1.6.10
Date: Tue, 24 Nov 2026 06:19:00 +0000
Message-ID: <592146.c7123807322@nixpkgs.nixlore.dev>
In-Reply-To: <592146@nixpkgs.nixlore.dev>
References: <592146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592146#issuecomment-7123807322
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592146`
Commit: [`f9440943899f6dbbfc00e0749c39b92beb4e1f27`](https://github.com/NixOS/nixpkgs/commit/f9440943899f6dbbfc00e0749c39b92beb4e1f27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9440943899f6dbbfc00e0749c39b92beb4e1f27..pull/592146/head))
Merge: [`f789de637ab5df8ab9d5415c459edeb560d6486a`](https://github.com/NixOS/nixpkgs/commit/f789de637ab5df8ab9d5415c459edeb560d6486a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45338597033/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mzz23ar1xb31qki9h2gdwy49a87r6r1x-python3.14-meshcore-cli-1.6.10-dist \
  /nix/store/m9aaj98s5kjhk1dhs1wc4rsdslriylsy-python3.14-meshcore-cli-1.6.10 \
  /nix/store/z1kvsqnrjpb50jyngq4nx64c3s4vkn8l-python3.13-meshcore-cli-1.6.10 \
  /nix/store/f31m9raj2lddq2ysfxijp7b7i4v14m1m-python3.14-meshcore-cli-1.6.10 \
  /nix/store/6dj99dnbiz0jxm3d1c1pka13m54fv3kc-python3.14-meshcore-cli-1.6.10-dist \
  /nix/store/z6db5bah1vhf5qfjb426jy8jqs6dr5hf-python3.13-meshcore-cli-1.6.10-dist \
  /nix/store/1yhzwhnb79jjsgkyxapqxlpm9zrn89s4-python3.14-meshcore-dev-meshcore-3.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f149b00niyhy4j1pfvgf0x9yqxph61qz-python3.13-meshcore-cli-1.6.10-dist \
  /nix/store/5025wnyi3wkdppw96wadvgy8bxafc4jr-python3.13-meshcore-cli-1.6.10 \
  /nix/store/vm2wc1cj4s64w5f8gxv4i072hx24dxga-python3.14-meshcore-cli-1.6.10 \
  /nix/store/hx01rfzd4ymiklp0r7mqdn6mn073f4jz-python3.14-meshcore-cli-1.6.10-dist \
  /nix/store/0wkf5azp6mxx7dbxchj6cw7gr078cjxc-python3.14-meshcore-cli-1.6.10 \
  /nix/store/g4bwk94xn72cric2013cs3zdxly9b2ms-python3.14-meshcore-cli-1.6.10-dist \
  /nix/store/rp4sg9gwiffwny00751mm2a6k8wmw13s-python3.14-meshcore-dev-meshcore-3.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/whrjhkb18ydc6vr6f0i9lhnnsqgs8bz2-python3.13-meshcore-cli-1.6.10-dist \
  /nix/store/jzp8javs91v58yxjp942ba24i4756kwf-python3.14-meshcore-cli-1.6.10-dist \
  /nix/store/58rxm5b12wypfkznqpln41qqa658ln8f-python3.13-meshcore-cli-1.6.10 \
  /nix/store/9d4ba4izmgmcj7phrkgjgvb04vbn7qxv-python3.14-meshcore-cli-1.6.10 \
  /nix/store/nnxix9c8ykr2pzr710mrk0iyx32fd5yi-python3.14-meshcore-cli-1.6.10 \
  /nix/store/yq1c5i51kl0qdy3n9vgzs3vydfj5a4a6-python3.14-meshcore-cli-1.6.10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.meshcore-cli
- meshcore-cli
- home-assistant-custom-components.meshcore
- python314Packages.meshcore-cli

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- meshcore-cli
- python314Packages.meshcore-cli
- python313Packages.meshcore-cli
- home-assistant-custom-components.meshcore

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- meshcore-cli
- python313Packages.meshcore-cli
- python314Packages.meshcore-cli
