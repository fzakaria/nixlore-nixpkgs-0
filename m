From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tubeup: 2025.5.11 -> 2026.5.8
Date: Sat, 31 Oct 2026 12:51:55 +0000
Message-ID: <493839.c6543596382@nixpkgs.nixlore.dev>
In-Reply-To: <493839@nixpkgs.nixlore.dev>
References: <493839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493839#issuecomment-6543596382
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 493839 --eval local`
Commit: [`df664420d9f298dc8930ef63934932b22c94351a`](https://github.com/NixOS/nixpkgs/commit/df664420d9f298dc8930ef63934932b22c94351a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df664420d9f298dc8930ef63934932b22c94351a..pull/493839/head))
Merge: [`e7647ff2a728cbc3559e0e1e9ebe8265214f1695`](https://github.com/NixOS/nixpkgs/commit/e7647ff2a728cbc3559e0e1e9ebe8265214f1695)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41200691695/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5fppds2jyx005irw5d4hd0i8srdpgsqi-python3.13-tubeup-2026.5.8 \
  /nix/store/5b0j1m8ngcg28p4kndsiz0qnnga9pqyb-python3.14-tubeup-2026.5.8-dist \
  /nix/store/96r67rd45l5ym5b092pxi22f2v0ckbcw-python3.14-tubeup-2026.5.8 \
  /nix/store/9swn0qnmjp2kwkpzav7r232c8r05s1qq-python3.13-tubeup-2026.5.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lxrm6l04hq6f8kzn2jc0wbbcbim76nrn-python3.14-tubeup-2026.5.8-dist \
  /nix/store/1l5dc5xalzjjhagcrxb5lgw2ddhbcyxi-python3.14-tubeup-2026.5.8 \
  /nix/store/4hffv46kqpcdx497jnyp8c1j2xykzjfm-python3.13-tubeup-2026.5.8-dist \
  /nix/store/w662prim1rwi63g2dzmpk359idw5s6hr-python3.13-tubeup-2026.5.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cfaxdx5algm345p101bzq71bv108zpb7-python3.14-tubeup-2026.5.8 \
  /nix/store/w3369jddm46gb2m29xkb7addv16i8xag-python3.14-tubeup-2026.5.8-dist \
  /nix/store/f5zgm6q4559d4nnn8cdkjfv3p8ck5wpz-python3.13-tubeup-2026.5.8 \
  /nix/store/phwcj463bihwg0c0zlwnrkyg2cw5v4q7-python3.13-tubeup-2026.5.8-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.tubeup
- python314Packages.tubeup

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.tubeup
- python313Packages.tubeup

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.tubeup
- python314Packages.tubeup
