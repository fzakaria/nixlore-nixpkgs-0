From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.8.4 -> 2.1.1
Date: Fri, 06 Nov 2026 07:26:34 +0000
Message-ID: <558201.c6679617441@nixpkgs.nixlore.dev>
In-Reply-To: <558201@nixpkgs.nixlore.dev>
References: <558201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558201#issuecomment-6679617441
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 558201`
Commit: [`75239dd31aef3281670ecd1a52bbfbbd30703be9`](https://github.com/NixOS/nixpkgs/commit/75239dd31aef3281670ecd1a52bbfbbd30703be9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75239dd31aef3281670ecd1a52bbfbbd30703be9..pull/558201/head))
Merge: [`e5256ec8379570f0c819711e5cc87280bd0d0ade`](https://github.com/NixOS/nixpkgs/commit/e5256ec8379570f0c819711e5cc87280bd0d0ade)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42180006075/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0jxw1fkqk2bpy8vjvqs0rcabap9q7bzv-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/rlmk2hy9byj7f9l4d3sk8b70j5iwpiq4-octave-11.3.0-financial-0.5.4 \
  /nix/store/iyyxwhfzwavjjmfaxfadl8fi5pa1zvpb-octave-11.3.0-statistics-2.1.1 \
  /nix/store/5dji82amdxx0pjxsfkbm3qm6giwgs3j3-octave-11.3.0-optim-1.6.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ly4qd76rpgpc045n40fiaw48fqrlv1vc-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/9d5g8d9wgaw144axv3b7q96is95p3isj-octave-11.3.0-optim-1.6.3 \
  /nix/store/vrxf7hg5qyf67dwh6dyrv07agib0qr4j-octave-11.3.0-statistics-2.1.1 \
  /nix/store/lbb3ppwfwcal6n2gkj37czy1x0mph2fl-octave-11.3.0-financial-0.5.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6i4malwsksb5wc6rckpa29228vsdsidr-octave-11.3.0-optim-1.6.3 \
  /nix/store/hkyiyfkxvslq4a8gh6cnfbha1lshxxmq-octave-11.3.0-financial-0.5.4 \
  /nix/store/n544a73314swaykig20p3sbvrq4dh8kd-octave-11.3.0-statistics-2.1.1 \
  /nix/store/wjyialydgi9aapiwha6r4pw9chirmify-octave-11.3.0-ncarray-1.0.6
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- octavePackages.financial
- octavePackages.statistics
- octavePackages.ncarray
- octavePackages.optim

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- octavePackages.ncarray
- octavePackages.statistics
- octavePackages.optim
- octavePackages.financial

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- octavePackages.financial
- octavePackages.ncarray
- octavePackages.optim
- octavePackages.statistics
