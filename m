From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.5.11 -> 2.5.12
Date: Sat, 24 Oct 2026 23:04:18 +0000
Message-ID: <578257.c6390662149@nixpkgs.nixlore.dev>
In-Reply-To: <578257@nixpkgs.nixlore.dev>
References: <578257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578257#issuecomment-6390662149
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578257`
Commit: [`cd1669afda570105cb69f06d2a6b5b91a1582080`](https://github.com/NixOS/nixpkgs/commit/cd1669afda570105cb69f06d2a6b5b91a1582080) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd1669afda570105cb69f06d2a6b5b91a1582080..pull/578257/head))
Merge: [`fba231b35af7d8e7f56cb0d0c439729fdc174b4e`](https://github.com/NixOS/nixpkgs/commit/fba231b35af7d8e7f56cb0d0c439729fdc174b4e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40140978001/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bq13301fkrav6gqbsigr72gvvw20d58v-onedrive-2.5.12-doc \
  /nix/store/apdg8pidifnm3791zy7xwhjagg5vmfyc-onedrive-2.5.12 \
  /nix/store/rkxrm1n1jycp1xvabwlxhm0s8wcqfzs7-onedrive-2.5.12-man \
  /nix/store/v7kz9hl4d5rij2x350yrbh9zybxr4j1r-onedrivegui-1.3.2-dist \
  /nix/store/yiss5xzpd03dr415j92bwx6wc71bzxrw-onedrivegui-1.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fi1496c1g4x42zk2526w7hicacqw7fzq-onedrive-2.5.12-man \
  /nix/store/0yngpq280hh8wb0svnifw6jspqi54pvf-onedrive-2.5.12-doc \
  /nix/store/7h0daygjabhnf824ybcz1w9hvddwlsmb-onedrivegui-1.3.2-dist \
  /nix/store/kf9jfayavsa3jnf07yig4kdxrr81ln00-onedrive-2.5.12 \
  /nix/store/rjcxc2cjhk42bg1ilawcl7q96b3icy34-onedrivegui-1.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- onedrive
- onedrivegui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- onedrive
- onedrivegui
