From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textparser: 0.24.0 -> 0.26.2
Date: Fri, 23 Oct 2026 01:52:17 +0000
Message-ID: <559767.c6355480007@nixpkgs.nixlore.dev>
In-Reply-To: <559767@nixpkgs.nixlore.dev>
References: <559767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559767#issuecomment-6355480007
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559767`
Commit: [`2f4c9a5f43e5ae1f305c02c0e1b1609a53bcd43f`](https://github.com/NixOS/nixpkgs/commit/2f4c9a5f43e5ae1f305c02c0e1b1609a53bcd43f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f4c9a5f43e5ae1f305c02c0e1b1609a53bcd43f..pull/559767/head))
Merge: [`9eac918f0b3aa2c6dfdb1a26d78390d5c2157f61`](https://github.com/NixOS/nixpkgs/commit/9eac918f0b3aa2c6dfdb1a26d78390d5c2157f61)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39886179329/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pqxkxz0h0zp7lg2ajg13b1mr8ahcgnr3-python3.14-textparser-0.26.2 \
  /nix/store/6m0f6krqld4h45ar7d55y4rdl7vkipv3-python3.13-cantools-41.4.3-dist \
  /nix/store/xm2pkzpn0wch8m9d0jzh9dv9vdw2m3yg-python3.13-textparser-0.26.2-dist \
  /nix/store/54vslfj6ji0mvsdsscpkn3vn5l5s200l-python3.14-cantools-41.4.3 \
  /nix/store/n1wbl1nqg9s8qdkb7zcjzn1ig7xksp37-python3.14-cantools-41.4.3-dist \
  /nix/store/3sdqnaqxcq5j81xsqy02h8n8hbcqbnzm-python3.14-textparser-0.26.2-dist \
  /nix/store/045zi6i5abldn2vf9nc3bm9x18mqx0nn-python3.13-cantools-41.4.3 \
  /nix/store/lx0878cb9fyx8b6divn9021kwx6a49vm-python3.13-textparser-0.26.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d54hca3shvix8m7c4l3mk5135dr2bv8z-python3.13-cantools-41.4.3 \
  /nix/store/3gl65jhhzalvybvwrvvfw6rpv0i5xbf3-python3.13-cantools-41.4.3-dist \
  /nix/store/jf8nzh6y4gwsj3jpb4gjp9j76khvnx66-python3.14-cantools-41.4.3-dist \
  /nix/store/p4xb2n3aydapazpwamvgrvjmcnpglqs1-python3.13-textparser-0.26.2 \
  /nix/store/vsgcq5w87khy2as0jdr8f2gpb98d66bb-python3.14-textparser-0.26.2 \
  /nix/store/hg5iasxjvc9plj0l5lxddaw17v5jh1bs-python3.14-textparser-0.26.2-dist \
  /nix/store/7mc834822gq15bvwgb24whbc46afja55-python3.13-textparser-0.26.2-dist \
  /nix/store/7agvcnh1x6blqr4dy0rjf3sh7a5ph6lr-python3.14-cantools-41.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yyihv3pcwfx2zgmrz72ac512w14r5sk2-python3.14-textparser-0.26.2 \
  /nix/store/jrw62wfdav9qxkf2kj1ip9ngc2lcvwqc-python3.14-textparser-0.26.2-dist \
  /nix/store/5l1ygxn7in0mcv9jn1i2rk3iwqf4iw5r-python3.13-textparser-0.26.2-dist \
  /nix/store/011645lkxjm7vncis2bfj0hwsl227hxb-python3.13-textparser-0.26.2
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.textparser
- python314Packages.textparser
- python313Packages.cantools
- python314Packages.cantools

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.textparser
- python314Packages.textparser
- python314Packages.cantools
- python313Packages.cantools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.textparser
- python314Packages.textparser
