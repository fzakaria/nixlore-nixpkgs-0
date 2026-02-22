From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.mysql-connector: fix build
Date: Sun, 22 Feb 2026 21:06:55 +0000
Message-ID: <493121.c3941709037@nixpkgs.nixlore.dev>
In-Reply-To: <493121@nixpkgs.nixlore.dev>
References: <493121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493121#issuecomment-3941709037
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493121`
Commit: [`f85360c56f29c52755e2b3f87642bb3c27a3beae`](https://github.com/NixOS/nixpkgs/commit/f85360c56f29c52755e2b3f87642bb3c27a3beae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f85360c56f29c52755e2b3f87642bb3c27a3beae..pull/493121/head))
Merge: [`d06fc6f3f6c79e46483276a926756e809addf0f4`](https://github.com/NixOS/nixpkgs/commit/d06fc6f3f6c79e46483276a926756e809addf0f4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22284567159

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493121-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/drlqxgil7ipcrwnjalh4z0919y8nf6a2-python3.13-mysql-connector-9.6.0 \
  /nix/store/iwif2pxi1sbdqh8dad70wpy0gxlxpkjy-python3.13-mysql-connector-9.6.0-dist \
  /nix/store/vcwvbgrbjlrkh5g7w7n35b5i65dlvzl3-python3.14-mysql-connector-9.6.0 \
  /nix/store/hgi58rrg62chfvdf4k4x4q35zfwn2155-python3.14-mysql-connector-9.6.0-dist \
  /nix/store/c5ix0w9bijn84q0smwcyfdq0zm8fjxm4-sqlit-tui-1.3.1 \
  /nix/store/yc93a1rxxrb3h2v0j0psp32yh8ic41ck-sqlit-tui-1.3.1-dist \
  /nix/store/lliah5a3bnpfnnxcj8zkbzpzvjqrw97x-sqlite3-to-mysql-2.5.1 \
  /nix/store/9ksxhl9dz2277znrk27gcb1dxir2fh43-sqlite3-to-mysql-2.5.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493121-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l1f8bdd751g2bvxfy4d1smxfh2ilffrd-python3.13-mysql-connector-9.6.0 \
  /nix/store/bachmg490b15cw7wggp6cqvkfkaipm62-python3.13-mysql-connector-9.6.0-dist \
  /nix/store/d2cvah6abqd02dvdmgg0a59nxp3is2i2-python3.14-mysql-connector-9.6.0 \
  /nix/store/sj2y0ls2scm4vah8a4sj7pavpwi5ap3j-python3.14-mysql-connector-9.6.0-dist \
  /nix/store/94jsr1dp7yhbgkyfwzfr95qi1fdn5qxa-sqlit-tui-1.3.1 \
  /nix/store/8jzq3wv56q5s3sr313rb8y7gv49lg52r-sqlit-tui-1.3.1-dist \
  /nix/store/3r3b1g5z8j3wd2b363rsns44n3xavizg-sqlite3-to-mysql-2.5.1 \
  /nix/store/8pw4xd8fnkwd5nx51ipxmj8ggizy5j7i-sqlite3-to-mysql-2.5.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493121-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jai8gp51c1hi1lj6b7qi05fwpp62nxmn-python3.13-mysql-connector-9.6.0 \
  /nix/store/yflimxqvgkb0x01jzplh6jind1fp29pz-python3.13-mysql-connector-9.6.0-dist \
  /nix/store/jhg8xsmmsxf62fgnq6ls7r6cqhppwrad-python3.14-mysql-connector-9.6.0 \
  /nix/store/m4jm8m4k0xy1iazbqq80q7kc3b6gjc6d-python3.14-mysql-connector-9.6.0-dist \
  /nix/store/syhhds4i9dlgcp6mkbdsxa041zj0h6fx-sqlite3-to-mysql-2.5.1 \
  /nix/store/1mimidfff7wzq87wjz5bwq7s7gqp2via-sqlite3-to-mysql-2.5.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493121-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/10wgfbl2cypsjnraqkpa18a1zbgh775j-python3.13-mysql-connector-9.6.0 \
  /nix/store/3kdmblz6lk1j77wq5vs5p2jl03j3ssb1-python3.13-mysql-connector-9.6.0-dist \
  /nix/store/dnzsfbl4kwrcrx0k0z69y38ypq5j28yx-python3.14-mysql-connector-9.6.0 \
  /nix/store/j9bl3j9ccf34kcx923acyizl9c5dgfah-python3.14-mysql-connector-9.6.0-dist \
  /nix/store/v96fl3xq8z9ak6m0wzvsd8zdb45qp6sg-sqlit-tui-1.3.1 \
  /nix/store/vyw1f2df2jlxv7hjzb5crbinm98q4ppp-sqlit-tui-1.3.1-dist \
  /nix/store/j7br0sz3x9a6cagz2s3dy9xr06i0s9dq-sqlite3-to-mysql-2.5.1 \
  /nix/store/hal6dvmpynanwk6lsspwn5mj2zp87kb6-sqlite3-to-mysql-2.5.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.mysql-connector
- python313Packages.mysql-connector.dist
- python314Packages.mysql-connector
- python314Packages.mysql-connector.dist
- sqlit-tui
- sqlit-tui.dist
- sqlite3-to-mysql
- sqlite3-to-mysql.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.mysql-connector
- python313Packages.mysql-connector.dist
- python314Packages.mysql-connector
- python314Packages.mysql-connector.dist
- sqlit-tui
- sqlit-tui.dist
- sqlite3-to-mysql
- sqlite3-to-mysql.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- sqlit-tui
- sqlit-tui.dist

  :white_check_mark: 6 packages built:

- python313Packages.mysql-connector
- python313Packages.mysql-connector.dist
- python314Packages.mysql-connector
- python314Packages.mysql-connector.dist
- sqlite3-to-mysql
- sqlite3-to-mysql.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.mysql-connector
- python313Packages.mysql-connector.dist
- python314Packages.mysql-connector
- python314Packages.mysql-connector.dist
- sqlit-tui
- sqlit-tui.dist
- sqlite3-to-mysql
- sqlite3-to-mysql.dist
