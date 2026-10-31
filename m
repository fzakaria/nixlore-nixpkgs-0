From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydal: 20260313.1 -> 20260520.0
Date: Sat, 31 Oct 2026 02:41:31 +0000
Message-ID: <524424.c6537927193@nixpkgs.nixlore.dev>
In-Reply-To: <524424@nixpkgs.nixlore.dev>
References: <524424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524424#issuecomment-6537927193
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 524424 --eval local`
Commit: [`c4f7d7558fdf2efe9ca7310311062413c34fc08b`](https://github.com/NixOS/nixpkgs/commit/c4f7d7558fdf2efe9ca7310311062413c34fc08b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4f7d7558fdf2efe9ca7310311062413c34fc08b..pull/524424/head))
Merge: [`332ce8e51eb8fd49076dda08b3db73f5703c81a0`](https://github.com/NixOS/nixpkgs/commit/332ce8e51eb8fd49076dda08b3db73f5703c81a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41159009884/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhsi39jyjz19yn9kw10gab7a39q591cd-python3.13-pydal-20260520.0 \
  /nix/store/9l756pyh9cbqw72d4prs6bhy3d6m69ai-python3.14-pydal-20260520.0 \
  /nix/store/8z5s2ymfcxzsf0zkwsg3wkg651jjnzfd-python3.13-pytm-1.3.1 \
  /nix/store/jsmmwv4fd2rv4jnxaf5dpjqmm5m2qkrz-python3.14-pytm-1.3.1-dist \
  /nix/store/2clm1c7br0ai1zrjw5kkq601wajbcs7g-python3.13-pytm-1.3.1-dist \
  /nix/store/6fhvjq6wsdx1wvf69qmiin4sk3jf349x-python3.14-pydal-20260520.0-dist \
  /nix/store/w5czya3hpvqbx7ppqmg40zxpdmhbklfa-python3.13-pydal-20260520.0-dist \
  /nix/store/mwpw7qmxxcrcpljd35vw5qsbclbk4275-python3.14-pytm-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/716jz3fpp40kkngr0gikjfm9w1rj4hhq-python3.14-pydal-20260520.0-dist \
  /nix/store/p09y46bs3v1db24lrl1mnzgk3kn0fi0z-python3.13-pydal-20260520.0 \
  /nix/store/2d5gn23lpfhhsbb37l3ss0q97f4w9qsa-python3.13-pytm-1.3.1-dist \
  /nix/store/d56wxdfa8vn58j8gkqm4lgfl82g1m5yq-python3.14-pytm-1.3.1 \
  /nix/store/slrfsn2j16nkyss64j2pib6rihapj5d5-python3.13-pydal-20260520.0-dist \
  /nix/store/3483jhi68czw1y8gcw9mjfnybqjrh9jc-python3.14-pytm-1.3.1-dist \
  /nix/store/6zdj7nljrz2bflif6fcck3hlbzbshr40-python3.13-pytm-1.3.1 \
  /nix/store/bs5wwm2i3qdjv465vh2frr72s1yzx9fg-python3.14-pydal-20260520.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/15z03w3kfcbhsckkznnxa9jnv4n4g8s7-python3.13-pydal-20260520.0 \
  /nix/store/91089k5dxm49flm83nffjrkha14g1g70-python3.13-pytm-1.3.1 \
  /nix/store/mqmriginn9xsn6hf590kz30wx8ma13sc-python3.13-pydal-20260520.0-dist \
  /nix/store/4ysljz60vkgl3wacm9rx2mif3wyna886-python3.14-pydal-20260520.0 \
  /nix/store/ybkql3ingapa254xd1k29i5i8vkvsqga-python3.14-pytm-1.3.1 \
  /nix/store/b5j1xj48wj3aqxqbcvvz7fpyhgibam62-python3.14-pytm-1.3.1-dist \
  /nix/store/vrih12cjj8xcxy9ivyhl7qmra9c1pplp-python3.14-pydal-20260520.0-dist \
  /nix/store/l29lyyvclf3p34kq3g7wvq14qjrvd9bi-python3.13-pytm-1.3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pydal
- python314Packages.pydal
- python313Packages.pytm
- python314Packages.pytm

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pydal
- python314Packages.pydal
- python314Packages.pytm
- python313Packages.pytm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.pydal
- python313Packages.pytm
- python314Packages.pydal
- python314Packages.pytm
