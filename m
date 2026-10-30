From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.harlequin-postgres: 1.3.1 -> 1.6.0
Date: Fri, 30 Oct 2026 20:50:38 +0000
Message-ID: <559033.c6533191508@nixpkgs.nixlore.dev>
In-Reply-To: <559033@nixpkgs.nixlore.dev>
References: <559033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559033#issuecomment-6533191508
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 559033`
Commit: [`2fc8f78901aa21d4df537267ad9380debf95c3ec`](https://github.com/NixOS/nixpkgs/commit/2fc8f78901aa21d4df537267ad9380debf95c3ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fc8f78901aa21d4df537267ad9380debf95c3ec..pull/559033/head))
Merge: [`7fff9df61e3fe32dfb59d1059008ac7839710246`](https://github.com/NixOS/nixpkgs/commit/7fff9df61e3fe32dfb59d1059008ac7839710246)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41120277687/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/95ibwvximjxsnrk8jjxy69g24g6l046k-harlequin-2.17.0 \
  /nix/store/cz7hphbk34bsgg98m13bzpbsqmfhppzh-python3.14-harlequin-postgres-1.5.2-dist \
  /nix/store/q82wz1n8s8i7l9d2hm8iwci69ih4c4sy-harlequin-2.17.0-dist \
  /nix/store/2a1aa6nbnv3kza7pxa56qbn94jcj98nl-python3.14-harlequin-postgres-1.5.2 \
  /nix/store/1knz1wfv12nr066i7a664l224l3pk928-python3.13-harlequin-postgres-1.5.2 \
  /nix/store/97kx2sid70a2da526mvsp409hi2ifliw-python3.13-harlequin-postgres-1.5.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1wsjbzyw7kkz4rw689and9npm3rhqf8r-harlequin-2.17.0-dist \
  /nix/store/hx2qiad36wk1wqclvx09xgk9wifkrbvd-harlequin-2.17.0 \
  /nix/store/l2hhkvdqcxidwcxx9kx3i7qfzwh6in9i-python3.14-harlequin-postgres-1.5.2-dist \
  /nix/store/bcvhzkwqk7gfma5yvpxpplfm9s76f85h-python3.13-harlequin-postgres-1.5.2 \
  /nix/store/fn4bqqgqlq1fjqyf70qvskgk6ca0f6v0-python3.14-harlequin-postgres-1.5.2 \
  /nix/store/v6yfwbiddqmwxwjjg8ggp04g1v08n00y-python3.13-harlequin-postgres-1.5.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rhx4djijk10zwn67lvkgqadb39l0pg95-python3.13-harlequin-postgres-1.5.2 \
  /nix/store/1aj099az5ggvpjqfp5g5smzmq8zfjxai-harlequin-2.17.0-dist \
  /nix/store/75sh00m5774kn53cj8g9pv5khvq90smr-python3.14-harlequin-postgres-1.5.2-dist \
  /nix/store/v4rcshn73v4h98drljf6asl5dsqpv49w-python3.14-harlequin-postgres-1.5.2 \
  /nix/store/dmk4kmavc1zmqvd25nk9f9ibxagx7kq3-python3.13-harlequin-postgres-1.5.2-dist \
  /nix/store/7gg7s9z4x4crgnwv445v63pv01wkk7sh-harlequin-2.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.harlequin-postgres
- python314Packages.harlequin-postgres
- harlequin

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.harlequin-postgres
- python314Packages.harlequin-postgres
- harlequin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- harlequin
- python313Packages.harlequin-postgres
- python314Packages.harlequin-postgres
