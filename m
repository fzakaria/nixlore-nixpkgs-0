From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.daqp: 0.9.1 -> 0.11.2
Date: Mon, 16 Nov 2026 22:27:03 +0000
Message-ID: <589035.c6931262643@nixpkgs.nixlore.dev>
In-Reply-To: <589035@nixpkgs.nixlore.dev>
References: <589035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589035#issuecomment-6931262643
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589035`
Commit: [`45199a70893c3bf046daa67fa524ec80a280f0d9`](https://github.com/NixOS/nixpkgs/commit/45199a70893c3bf046daa67fa524ec80a280f0d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45199a70893c3bf046daa67fa524ec80a280f0d9..pull/589035/head))
Merge: [`a40716751f0b382a70d392d084e65119ff21dd0e`](https://github.com/NixOS/nixpkgs/commit/a40716751f0b382a70d392d084e65119ff21dd0e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43968191899/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kn4gr2jlila7p87babq58ggb1c4xpimd-python3.13-daqp-0.11.2-dist \
  /nix/store/b3rqg51iss4wz1fzgbi96w82k1hvgdv8-python3.14-qpsolvers-4.13.0-dist \
  /nix/store/427d382w25xyzc3wm68aizaz67pi7caf-python3.13-qpsolvers-4.13.0 \
  /nix/store/zn6wndh8i40y1iqp8g8pdqplrnirlnb5-python3.14-qpsolvers-4.13.0 \
  /nix/store/lnzvsy3lhy6fmvczm1xyyvaw9lda7c49-python3.14-daqp-0.11.2-dist \
  /nix/store/sqapak494mhrd9ls39cnl06qlvxqzahi-python3.13-qpsolvers-4.13.0-dist \
  /nix/store/mnlki98ffdskvdhqdvqbg5pn43gph13h-python3.14-daqp-0.11.2 \
  /nix/store/gczfiwsfn448rgxlnmsc9hz6lpbhqs77-python3.13-daqp-0.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l3nybg0x28zsw5jyf44yjydaxfp9wz5l-python3.14-qpsolvers-4.13.0-dist \
  /nix/store/3bnpbrfx0mqih45jan8va38nc484mw15-python3.14-daqp-0.11.2 \
  /nix/store/smkd8hkz468adxjcl38dwyl5165k0790-python3.14-daqp-0.11.2-dist \
  /nix/store/x3g58n3caqgwcbxi2vc11n6x07246lq0-python3.13-daqp-0.11.2-dist \
  /nix/store/f3gyg800h96mjxbm1845f0cffsvbimvz-python3.13-qpsolvers-4.13.0-dist \
  /nix/store/8fdsp250rikg726whn0fnqrihdhhap6w-python3.14-qpsolvers-4.13.0 \
  /nix/store/x7nzxssnngpcl8sz1yplmbhxmvbihq6a-python3.13-qpsolvers-4.13.0 \
  /nix/store/1mwhyp1a5yiv88h2z081kqc60vac8qm5-python3.13-daqp-0.11.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/411x0lz4z3w7xk3yv0z64lasqmp08990-python3.13-qpsolvers-4.13.0 \
  /nix/store/00wnfzyhjhkf7gc77b20gv3rcl948lrl-python3.13-daqp-0.11.2 \
  /nix/store/4m0z4wqaq06q7lwsppp7az5mkb1b526d-python3.14-qpsolvers-4.13.0 \
  /nix/store/1464hwgq8mzvx487mny973wxp7bsqr2i-python3.13-daqp-0.11.2-dist \
  /nix/store/6sbs7z07fcyix69nq5wcyc45yxz2nmq3-python3.14-qpsolvers-4.13.0-dist \
  /nix/store/z8gbw1abjdg5dl2gryd93h29j26fyyx3-python3.14-daqp-0.11.2-dist \
  /nix/store/21grb1klnb76m6bs9a7wlggfcs7xlrlw-python3.13-qpsolvers-4.13.0-dist \
  /nix/store/4hwpi51sdzgihb5dijffx6sf4smyd636-python3.14-daqp-0.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.daqp
- python314Packages.daqp
- python313Packages.qpsolvers
- python314Packages.qpsolvers

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.daqp
- python313Packages.daqp
- python314Packages.qpsolvers
- python313Packages.qpsolvers

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.daqp
- python313Packages.qpsolvers
- python314Packages.daqp
- python314Packages.qpsolvers
