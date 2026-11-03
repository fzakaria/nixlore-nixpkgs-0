From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rpkg: 1.69 -> 1.70
Date: Tue, 03 Nov 2026 04:04:52 +0000
Message-ID: <582490.c6595158336@nixpkgs.nixlore.dev>
In-Reply-To: <582490@nixpkgs.nixlore.dev>
References: <582490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582490#issuecomment-6595158336
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582490`
Commit: [`b6091f2451036dc5d82e0ccfc03fb9e42335898d`](https://github.com/NixOS/nixpkgs/commit/b6091f2451036dc5d82e0ccfc03fb9e42335898d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6091f2451036dc5d82e0ccfc03fb9e42335898d..pull/582490/head))
Merge: [`677c0d7612c8429cc3630453df2e93eeab22cce1`](https://github.com/NixOS/nixpkgs/commit/677c0d7612c8429cc3630453df2e93eeab22cce1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575262265/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5rp7a52fhr254gixh90bm4ff52f9k3cq-python3.13-rpkg-1.70 \
  /nix/store/0x7q95xv9zizjwq8r5hi55p52l6nc9z6-fedpkg-1.47-dist \
  /nix/store/4byyhyy65b457i6af9757xv8nqj9cqsg-python3.13-rpkg-1.70-dist \
  /nix/store/2zcx5r8fzvnjabnbll15iww1g3fxz5fj-python3.14-rpkg-1.70-dist \
  /nix/store/6xggn8zy727prqg5avz2in4g3grbbmnb-python3.14-rpkg-1.70 \
  /nix/store/c02zf40bqgifzz499pv7lsvirg9zhq5h-fedpkg-1.47
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5h9x09v16kghw73g3aiqjyqzzm36gjxj-python3.13-rpkg-1.70 \
  /nix/store/s0mklrpdag9yyv6h3kl9gq53mj7l9b0c-python3.13-rpkg-1.70-dist \
  /nix/store/ip114s8rc81ffamkxawplgjjdz8mi7as-fedpkg-1.47-dist \
  /nix/store/1hgb1gzmyazfjvwxbrsd23f1a9kk62rp-python3.14-rpkg-1.70-dist \
  /nix/store/zgykpr8jz1aqynjx68pkhwkdm0blr69m-python3.14-rpkg-1.70 \
  /nix/store/4z8cjgv8vg4is341s7i7mmm12b022853-fedpkg-1.47
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8cvwfdghm8g15zjma5gj3h7k5nv1wz65-python3.13-rpkg-1.70-dist \
  /nix/store/pvqmxk3lq82m4v9a0hr2iyalak9r61pc-fedpkg-1.47 \
  /nix/store/xazn41cgn95br9v1mnvan416k8s14ax6-python3.13-rpkg-1.70 \
  /nix/store/qfmchsvxawy4bjx9vmidh11h7jnpdy4n-python3.14-rpkg-1.70-dist \
  /nix/store/m77lni3wv5cfficamp3j6q3i8qc1ancc-fedpkg-1.47-dist \
  /nix/store/7dklgwipmcgvinqh7pkii8wzd2di68bn-python3.14-rpkg-1.70
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.rpkg
- python314Packages.rpkg
- fedpkg

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.rpkg
- python313Packages.rpkg
- fedpkg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- fedpkg
- python313Packages.rpkg
- python314Packages.rpkg
