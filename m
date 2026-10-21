From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytapo: 3.4.19 -> 3.4.31
Date: Wed, 21 Oct 2026 22:11:50 +0000
Message-ID: <567927.c6327681809@nixpkgs.nixlore.dev>
In-Reply-To: <567927@nixpkgs.nixlore.dev>
References: <567927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567927#issuecomment-6327681809
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567927`
Commit: [`872a5bb58f875228299ed61060041080a809148b`](https://github.com/NixOS/nixpkgs/commit/872a5bb58f875228299ed61060041080a809148b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/872a5bb58f875228299ed61060041080a809148b..pull/567927/head))
Merge: [`c323d109525948235217515788732028b5f20414`](https://github.com/NixOS/nixpkgs/commit/c323d109525948235217515788732028b5f20414)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39684140580/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zrpnb3grf1x9m117p0cvvvnkv9q8nj72-python3.14-pytapo-3.4.28-dist \
  /nix/store/0iskvmriglplvyrw8lrrapqy6h3xf7kv-python3.13-pytapo-3.4.28 \
  /nix/store/lxmffjhngyqy99kcym0dyyxjdfqss633-python3.14-pytapo-3.4.28 \
  /nix/store/d542yp4f2l25rbjh69clavh3ybangh7n-python3.13-pytapo-3.4.28-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/65j1njgag7ml9cqi4zgr9bx8zzyjjkh8-python3.13-pytapo-3.4.28 \
  /nix/store/mbrnwc138gj9fcp61205jxj0pq183wld-python3.14-pytapo-3.4.28 \
  /nix/store/1mhl02fr2s4778x4xg1nk2g0zcafwkr8-python3.14-pytapo-3.4.28-dist \
  /nix/store/b1k23nzd3za3maws2nvb2vn7r79200kq-python3.13-pytapo-3.4.28-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b9lqdqbljiv7hy59xbh4bcmk01rwipvx-python3.14-pytapo-3.4.28-dist \
  /nix/store/53qv14cp463lpjv00rgxdg3by639bmyz-python3.13-pytapo-3.4.28-dist \
  /nix/store/h3mq79arhj68d1jws9y09kcyrpyn6riz-python3.13-pytapo-3.4.28 \
  /nix/store/r6ix2kfh6lgyd4vh357q1dg5p6ryh7ri-python3.14-pytapo-3.4.28
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pytapo
- python313Packages.pytapo

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pytapo
- python314Packages.pytapo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pytapo
- python314Packages.pytapo
