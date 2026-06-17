From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.6.2 -> 7.6.3
Date: Wed, 17 Jun 2026 17:50:16 +0000
Message-ID: <532576.c4733619837@nixpkgs.nixlore.dev>
In-Reply-To: <532576@nixpkgs.nixlore.dev>
References: <532576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532576#issuecomment-4733619837
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 532576`
Commit: [`0d748024dc43669be5385dbc8422e4bcb0392585`](https://github.com/NixOS/nixpkgs/commit/0d748024dc43669be5385dbc8422e4bcb0392585) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d748024dc43669be5385dbc8422e4bcb0392585..pull/532576/head))
Merge: [`eec73a0c5aafb548f2eba4ca18349a152aaad486`](https://github.com/NixOS/nixpkgs/commit/eec73a0c5aafb548f2eba4ca18349a152aaad486)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/27703746199/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/q1jq4cxgq7fj1rzcxbjgj6rvzwiq2y99-atomic-operator-0.8.5 \
  /nix/store/kanpdgw0fs28qmzhymfcfpapqaiqiqxr-knowsmore-0.1.50-dist \
  /nix/store/55y7iv7yamwx7xh88m04w932dhc6lc6l-evil-winrm-py-1.6.0-dist \
  /nix/store/m2p8gj381wgmx17hw3z9hv6aj8sfbmjm-python3.13-psrpcore-0.3.1 \
  /nix/store/h5va66az2ha4qmzszn9bmdgqwhhhyv90-python3.14-pypsrp-0.9.1 \
  /nix/store/6ygdrmfp078vaa30fy0vf08iffzp45f4-powershell-7.6.3 \
  /nix/store/v3p0zhjrw6chpxymk7i2akrmw7rgzx4k-ilspycmd-9.1 \
  /nix/store/38i4ilxjkk6c2shswsv3llimk782hia7-windmill-1.601.1 \
  /nix/store/32fv4kv5byjdv4y546xxsdgg24pdq3gc-python3.13-pypsrp-0.9.1 \
  /nix/store/q6fn3j4740xihz4lb7z7sr0pcc6dqq66-netexec-1.5.1-dist \
  /nix/store/p6gngc35wnmm5wqppi0p3az3dz4baf52-netexec-1.5.1 \
  /nix/store/gr83sjpa2g1l97rghk33634cnsrs53jx-knowsmore-0.1.50 \
  /nix/store/0pnck741cj7z0z6fiz45v7ar87y20zpq-python3.13-pypsrp-0.9.1-dist \
  /nix/store/rj6rn6klrmhfx59h0bkbv3nlcl3ppan1-powershell-editor-services-4.6.0 \
  /nix/store/mm1gaapjldv8vhmbrkliamcqzxsfadkv-python3.13-psrpcore-0.3.1-dist \
  /nix/store/jlbdn2844v9m41mjcm8s49f4khcwc5sn-python3.14-psrpcore-0.3.1 \
  /nix/store/h05vzjv9inysz3bihyzhxkgqrdlrmkgw-evil-winrm-py-1.6.0 \
  /nix/store/c15bsnx1b7dcrkk8xmqq35w2fcksdqw4-adscan-9.1.0 \
  /nix/store/m331ihb8cv9ai3nhavyliqwwy6mr96dq-python3.14-pypsrp-0.9.1-dist \
  /nix/store/9mglvaxdiszqxy0qrhjndz2s0ihkmdfc-adscan-9.1.0-dist \
  /nix/store/p9nww7gb91r3ps83xvy30l2vkcliw4a9-atomic-operator-0.8.5-dist \
  /nix/store/yacpp924naari67aqx5rjn1glcwxvlsa-python3.14-psrpcore-0.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/sdm1vx13d8v29y194gy5rl4gcv0zrvfz-atomic-operator-0.8.5-dist \
  /nix/store/2m1xh0fqr2yq7kxpixvm15y14ka6siph-atomic-operator-0.8.5 \
  /nix/store/ck5k36diyjfpkrzxpc18ir77ab9jdpkj-netexec-1.5.1-dist \
  /nix/store/dypw8jz8n2f4m64z5b78hpn20lbi69n1-knowsmore-0.1.50-dist \
  /nix/store/yns0blfz1jf4lmm8ymm4kg7p86k24fka-python3.13-psrpcore-0.3.1 \
  /nix/store/15dmx0q0m62kmcvljfihj7r03p3xlqls-evil-winrm-py-1.6.0 \
  /nix/store/54ia5af99kyca7vli2wmzd47xh8ybx34-powershell-editor-services-4.6.0 \
  /nix/store/05rr60x2fkyfpsmjs3444648qnjhaxk7-netexec-1.5.1 \
  /nix/store/zg4vrg4fchyyqrb23gixdsk9q11621pw-python3.14-pypsrp-0.9.1-dist \
  /nix/store/xa9kn8cv2fbi0g8mmcj0vpn8k05k0iaa-python3.13-pypsrp-0.9.1 \
  /nix/store/dl54rgzkrllq8w73wq51f3as0mh31mcv-python3.13-psrpcore-0.3.1-dist \
  /nix/store/lfr33gi1m2344lmliv85mj9mds6hrxka-ilspycmd-9.1 \
  /nix/store/v9a8nhdcwbbvxchn7vgaz093fnl2k061-knowsmore-0.1.50 \
  /nix/store/7vrb2iy0n179148hg8b5gvz8rssx4jqi-python3.13-pypsrp-0.9.1-dist \
  /nix/store/gx4rhbyh2chb70cny881wysf0vm3n4pp-python3.14-psrpcore-0.3.1 \
  /nix/store/sxalafm73m1caqf4xiqvi654v8iv3adf-python3.14-pypsrp-0.9.1 \
  /nix/store/lq3f3xw3shllfgq8h8wxyy5knz44q67x-evil-winrm-py-1.6.0-dist \
  /nix/store/xa2bsasp37d2ks29asx6sbbhxawj6s8h-windmill-1.601.1 \
  /nix/store/yxl73ng0siwa6l4232jy53vnr4wh5qmq-powershell-7.6.3 \
  /nix/store/bisc7c5ifxxamp8hppja5adibma1bijy-python3.14-psrpcore-0.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/wq5hz8dngckav8ly65604ckwlcv8ri7x-ilspycmd-9.1 \
  /nix/store/gnlaq35xm4sccrsdbzmwbs28c49n47yc-powershell-editor-services-4.6.0 \
  /nix/store/my8sg5wy8qy2siam75mriwdv01ib9q2a-powershell-7.6.3
```
---
### `x86_64-linux`
:white_check_mark: 13 packages built:

- adscan
- atomic-operator
- evil-winrm-py
- ilspycmd
- knowsmore
- netexec
- powershell
- powershell-editor-services
- python313Packages.psrpcore
- python313Packages.pypsrp
- python314Packages.psrpcore
- python314Packages.pypsrp
- windmill

---
### `aarch64-linux`
:x: 1 package failed to build:

- adscan
:white_check_mark: 12 packages built:

- atomic-operator
- evil-winrm-py
- ilspycmd
- knowsmore
- netexec
- powershell
- powershell-editor-services
- python313Packages.psrpcore
- python313Packages.pypsrp
- python314Packages.psrpcore
- python314Packages.pypsrp
- windmill

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- ilspycmd
- powershell
- powershell-editor-services
