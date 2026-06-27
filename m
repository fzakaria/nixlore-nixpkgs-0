From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cssbeautifier: 1.15.4 -> 2.0.1
Date: Sat, 27 Jun 2026 04:35:27 +0000
Message-ID: <535900.c4815239446@nixpkgs.nixlore.dev>
In-Reply-To: <535900@nixpkgs.nixlore.dev>
References: <535900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535900#issuecomment-4815239446
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535900`
Commit: [`f6f55b1da7292da352d455e71f3a1a6ecad637bb`](https://github.com/NixOS/nixpkgs/commit/f6f55b1da7292da352d455e71f3a1a6ecad637bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6f55b1da7292da352d455e71f3a1a6ecad637bb..pull/535900/head))
Merge: [`88857c98924d03c4a1fa22ee1b270891a74e6ee3`](https://github.com/NixOS/nixpkgs/commit/88857c98924d03c4a1fa22ee1b270891a74e6ee3)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28278576795/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/x5dk8y2hxwmkxrpbjw6ww5cnkjxpjnpl-python3.13-cssbeautifier-2.0.1 \
  /nix/store/0iwk30km5fkwmi15s19vcxadj1p3bfd5-python3.13-cssbeautifier-2.0.1-dist \
  /nix/store/bl9n7nwq8vy0wm615cp83wdn9yvx5zpb-urlwatch-2.29 \
  /nix/store/c5z86ls8hksbqg11v2m3k1sr7vz8gybg-python3.14-cssbeautifier-2.0.1 \
  /nix/store/22xl7xdq48bzs5x5zx7jnw8xr8pwsjbk-djlint-1.36.4 \
  /nix/store/nddxrhff6v81yfw0i0cwq39c115x7qq9-urlwatch-2.29-dist \
  /nix/store/lpnic4kkvp8b9bgq3jkpda8lrhllzk4y-devtoolbox-1.3.0 \
  /nix/store/qyg1ji86y42cqwxcjgclx03i7nnqpaj0-style50-3.0.0 \
  /nix/store/mbpbm426p8dvbsz9x4i2impgbbilna92-djlint-1.36.4-dist \
  /nix/store/0s8v51bq5cwg10b4031w5hs4cyzpijrf-style50-3.0.0-dist \
  /nix/store/vi1dmc346x6s4h4h5i3p336gixn0a4zc-python3.14-cssbeautifier-2.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/caynpblf9cv7s12wn6aq7ii24dzzssj9-python3.14-cssbeautifier-2.0.1-dist \
  /nix/store/vnlzzmccwcs7lzpa062nms3l3yhdrdaq-devtoolbox-1.3.0 \
  /nix/store/cw5idijc8qard5aypsyv31g12sjqgdn5-style50-3.0.0 \
  /nix/store/prvgnwdymxg1570aflgkpc4c36bqwpkk-python3.13-cssbeautifier-2.0.1 \
  /nix/store/46f70mhwqrjzzk5y0jlsn13k4vzbx6ji-python3.13-cssbeautifier-2.0.1-dist \
  /nix/store/84pvqzm88kazfg3lci63x22w8qsc3f6z-djlint-1.36.4-dist \
  /nix/store/7sja76az315vqjck59rxsda1x83742g9-python3.14-cssbeautifier-2.0.1 \
  /nix/store/136rfr2az079bqs2q7wyfskm99m9m35x-urlwatch-2.29-dist \
  /nix/store/0g7y83516mxq68lpf5jfcw2g4b0v75xd-style50-3.0.0-dist \
  /nix/store/s0cm6mdqm8x249kdvhvgf50ar82mss2h-urlwatch-2.29 \
  /nix/store/w2hvp4fvgb4zpxpjxvvvc60ry2pyg0ja-djlint-1.36.4
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7rm71b0aqxz1ipm1xh4m7ylqj41h8rjh-python3.14-cssbeautifier-2.0.1-dist \
  /nix/store/5l0g5h4bchapki07fmr5ydd7s3rx7fk4-style50-3.0.0 \
  /nix/store/rcgq6nxgg1zzxa97yjm949j6r5yl2ns6-python3.13-cssbeautifier-2.0.1 \
  /nix/store/hs9brmbq40m5h042hrpvndimbi9zwji4-djlint-1.36.4-dist \
  /nix/store/jx6rl14cj2d8mgy5npb5ij2w9435gknh-python3.13-cssbeautifier-2.0.1-dist \
  /nix/store/djli24lxrich26wd3nj6l99r5q5nh4i1-urlwatch-2.29-dist \
  /nix/store/89qj1nrb7icxi3r3qdfwpfxfihxq7csg-python3.14-cssbeautifier-2.0.1 \
  /nix/store/096w4p0k3b7klfaa78k93lgcpmsg8k46-urlwatch-2.29 \
  /nix/store/adwgpyldqcfgwnn94bbkqirj99i6fivl-djlint-1.36.4 \
  /nix/store/0imbw5fbwzwjcn763839z27bvwzv0i5p-style50-3.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zz05w3mafvahggrir7gg2vz5clpinkyk-python3.13-cssbeautifier-2.0.1 \
  /nix/store/23lwh19bvavnd8fk2wa5i5sdgzrd6j09-python3.14-cssbeautifier-2.0.1 \
  /nix/store/whfzkkf61m8y44gs48z7xw6d1wrs8z6g-djlint-1.36.4-dist \
  /nix/store/li0alnv2b1xkfb01m2w17k7il7kkd69z-style50-3.0.0 \
  /nix/store/9m5dzb9dwwqn399gc4g71v7ng7gm3s54-python3.14-cssbeautifier-2.0.1-dist \
  /nix/store/hipkbzxcfgbx4lpi0sq77gjqz2mbp0r7-style50-3.0.0-dist \
  /nix/store/zwh32akpl5xbjp9rqhiqa7rbialpd040-urlwatch-2.29 \
  /nix/store/jfnfwxg6mlagjj51cbp0db49pq82ifjp-python3.13-cssbeautifier-2.0.1-dist \
  /nix/store/67hwksmh1zifi7dkq12bnr3q3jcgbjzw-urlwatch-2.29-dist \
  /nix/store/paqfgpj2x5sxcpbmnl21v665li3d2sjj-djlint-1.36.4
```
---
### `x86_64-linux`
:white_check_mark: 6 packages built:

- devtoolbox
- djlint
- python313Packages.cssbeautifier
- python314Packages.cssbeautifier
- style50
- urlwatch

---
### `aarch64-linux`
:white_check_mark: 6 packages built:

- devtoolbox
- djlint
- python313Packages.cssbeautifier
- python314Packages.cssbeautifier
- style50
- urlwatch

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- djlint
- python313Packages.cssbeautifier
- python314Packages.cssbeautifier
- style50
- urlwatch

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- djlint
- python313Packages.cssbeautifier
- python314Packages.cssbeautifier
- style50
- urlwatch
