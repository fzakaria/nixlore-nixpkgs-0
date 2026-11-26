From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-openpyxl: 3.1.5.20261017 -> 3.1.5.20261122
Date: Thu, 26 Nov 2026 03:36:31 +0000
Message-ID: <592912.c7181867794@nixpkgs.nixlore.dev>
In-Reply-To: <592912@nixpkgs.nixlore.dev>
References: <592912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592912#issuecomment-7181867794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592912`
Commit: [`0c544a2826edfd8fb62a9ed3e75d72b5d923f5d7`](https://github.com/NixOS/nixpkgs/commit/0c544a2826edfd8fb62a9ed3e75d72b5d923f5d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c544a2826edfd8fb62a9ed3e75d72b5d923f5d7..pull/592912/head))
Merge: [`1d2daa1dd2f855f4662cfc87ceb42a87e85c7c5b`](https://github.com/NixOS/nixpkgs/commit/1d2daa1dd2f855f4662cfc87ceb42a87e85c7c5b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45748839663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6c6mpylylhzas71hjwqwvv75j6196dmw-python3.14-types-openpyxl-3.1.5.20261122 \
  /nix/store/5hldgk7fwp9pc4q8rd2bhcy325vfsz8g-python3.14-types-openpyxl-3.1.5.20261122-dist \
  /nix/store/0ymfr1933k94al2snh8spc21an11gpvb-python3.13-types-openpyxl-3.1.5.20261122 \
  /nix/store/fvfyniyw0506drngy8yqwnp16dar4mps-python3.13-types-openpyxl-3.1.5.20261122-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ik5gh4hfmfab5qly230j8yzicanrbdrr-python3.13-types-openpyxl-3.1.5.20261122 \
  /nix/store/8wy1ppzck6n9p5lyssj1660vkg5nkc6j-python3.14-types-openpyxl-3.1.5.20261122-dist \
  /nix/store/bxy3ydv2zfnpnhcl166v435gmnrfd0w2-python3.14-types-openpyxl-3.1.5.20261122 \
  /nix/store/xvdcsf2gv4r1zg6m9lw1gsf0iiajawi7-python3.13-types-openpyxl-3.1.5.20261122-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ch3djld3prwqhhxh2hqc725kx2cx1ak6-python3.14-types-openpyxl-3.1.5.20261122-dist \
  /nix/store/ys57rp9b8qv5chqpgzqs8d6ssibcw79a-python3.14-types-openpyxl-3.1.5.20261122 \
  /nix/store/anp7p7fbc3ykkcfj5621wpv0g0c2ysrb-python3.13-types-openpyxl-3.1.5.20261122-dist \
  /nix/store/h7nigx68islcmyddwip7f9hwd3d4rs8g-python3.13-types-openpyxl-3.1.5.20261122
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.types-openpyxl
- python313Packages.types-openpyxl

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.types-openpyxl
- python314Packages.types-openpyxl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.types-openpyxl
- python314Packages.types-openpyxl
