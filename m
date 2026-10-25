From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stackit-iaas: 1.6.0 -> 1.9.1
Date: Sun, 25 Oct 2026 02:10:46 +0000
Message-ID: <576549.c6392308762@nixpkgs.nixlore.dev>
In-Reply-To: <576549@nixpkgs.nixlore.dev>
References: <576549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576549#issuecomment-6392308762
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576549`
Commit: [`8bab51cba2768bf7159828622dd1e734dab6ff47`](https://github.com/NixOS/nixpkgs/commit/8bab51cba2768bf7159828622dd1e734dab6ff47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bab51cba2768bf7159828622dd1e734dab6ff47..pull/576549/head))
Merge: [`1fd1dc0379b02ce69afc40cbd6c763097de48061`](https://github.com/NixOS/nixpkgs/commit/1fd1dc0379b02ce69afc40cbd6c763097de48061)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40149650294/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkwvxlr8jrnbsfiasiagmrwcvdnxgv4f-python3.14-stackit-iaas-1.7.0-dist \
  /nix/store/dvxxjdr2kq5mfz4fha2n5q1v4b47lh8d-prowler-5.45.0 \
  /nix/store/4mlqnzg19y72pqxly2ils403j0wd1c7c-prowler-5.45.0-dist \
  /nix/store/09xjnf4213zpbn67dl3a3l8h734l73cn-python3.13-stackit-iaas-1.7.0 \
  /nix/store/k15xzn5c2lldkx5bwmqh78d22pcr18r7-python3.13-stackit-iaas-1.7.0-dist \
  /nix/store/3y4ydim472nngsggw94zam34p6dsmmng-python3.14-stackit-iaas-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/681y0i8iv9gkxbd545ygs4b9cn95rind-python3.14-stackit-iaas-1.7.0 \
  /nix/store/c5ycg84lcpl3bkd1d8c5dai0hbpvws2c-prowler-5.45.0-dist \
  /nix/store/phpnsgh0h13mhk1nxrlg38kz0ls81bz8-python3.13-stackit-iaas-1.7.0-dist \
  /nix/store/83vv5q0p13hg93kimkkmvv17rdhfyfss-python3.13-stackit-iaas-1.7.0 \
  /nix/store/15ck805cxmjr6w84gi4qnanid8yx1ihy-prowler-5.45.0 \
  /nix/store/c4q2bpgnkn9qr9yncwrzdhqd8q6nsigs-python3.14-stackit-iaas-1.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sbc14qsascw9hsac2cv1frbbn6inhy6j-python3.14-stackit-iaas-1.7.0-dist \
  /nix/store/lf8flz0l2ghcjghby1dlj36r81qd7vaa-python3.13-stackit-iaas-1.7.0 \
  /nix/store/xjdmmh6vc9bbkn266r46qkfqpbs6hi96-prowler-5.45.0-dist \
  /nix/store/1g0riag7pzkgl7vkrfgry3b4nrx4bis3-prowler-5.45.0 \
  /nix/store/08zad6rpijdyq5m49pk2a467p3w65pgz-python3.13-stackit-iaas-1.7.0-dist \
  /nix/store/70s0wa2rfgbmmvyrl6lplarzryra4jmx-python3.14-stackit-iaas-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.stackit-iaas
- python314Packages.stackit-iaas
- prowler

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.stackit-iaas
- python313Packages.stackit-iaas
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- prowler
- python313Packages.stackit-iaas
- python314Packages.stackit-iaas
