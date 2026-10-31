From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.guidance: 0.3.1 -> 0.3.2
Date: Sat, 31 Oct 2026 13:18:09 +0000
Message-ID: <488453.c6543869680@nixpkgs.nixlore.dev>
In-Reply-To: <488453@nixpkgs.nixlore.dev>
References: <488453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488453#issuecomment-6543869680
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 488453 --eval local`
Commit: [`6e5e1865fc52b3f72fbb411a031151063f78950a`](https://github.com/NixOS/nixpkgs/commit/6e5e1865fc52b3f72fbb411a031151063f78950a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e5e1865fc52b3f72fbb411a031151063f78950a..pull/488453/head))
Merge: [`cd3973fe18b9a6b8ec5a30b8d8fa20e1a1ee2b23`](https://github.com/NixOS/nixpkgs/commit/cd3973fe18b9a6b8ec5a30b8d8fa20e1a1ee2b23)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41202883271/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4a113w6xn4i8cax4nh62z5c4i73i111-python3.14-guidance-0.3.2-dist \
  /nix/store/905vz1dyc5cq5564bzxj2zxlqr06d467-python3.13-guidance-0.3.2-dist \
  /nix/store/h0s2gi4108hwzzcrd4lkrfbxydz5mfz3-python3.13-guidance-0.3.2 \
  /nix/store/ci1c36hfzzhz99jgl34ja9b45ml8hbv0-python3.14-guidance-0.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f18apfr6bplchmk5icm2fdaxk8hvfb3z-python3.14-guidance-0.3.2-dist \
  /nix/store/a66r5rrcxsxjjszxcnfmgz07wg58w0fv-python3.14-guidance-0.3.2 \
  /nix/store/01p46qz38hb8b0m6xf282cy6bhj83ans-python3.13-guidance-0.3.2 \
  /nix/store/9blsr66ck816wnvwqvhhrb17sg134bp3-python3.13-guidance-0.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/04wvamykwcfhs3rld2adcxff7iaqlbi2-python3.13-guidance-0.3.2 \
  /nix/store/7v1c3rk6da0qig9shpiv8jc5brspzg4j-python3.13-guidance-0.3.2-dist \
  /nix/store/p8z15w0i21jqv8s7yj5p5b6fvi5i0jxc-python3.14-guidance-0.3.2-dist \
  /nix/store/h08k02r3i02fwc8nmgd58qch70si3yjz-python3.14-guidance-0.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.guidance
- python313Packages.guidance

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.guidance
- python314Packages.guidance

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.guidance
- python314Packages.guidance
