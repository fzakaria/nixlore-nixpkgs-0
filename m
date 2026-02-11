From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update scipopt-{soplex,scip,gcg,ug}
Date: Wed, 11 Feb 2026 21:27:47 +0000
Message-ID: <489095.c3887318422@nixpkgs.nixlore.dev>
In-Reply-To: <489095@nixpkgs.nixlore.dev>
References: <489095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489095#issuecomment-3887318422
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489095`
Commit: [`78cddaa87c2c692977e3eb93e573a5883ec2deb0`](https://github.com/NixOS/nixpkgs/commit/78cddaa87c2c692977e3eb93e573a5883ec2deb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78cddaa87c2c692977e3eb93e573a5883ec2deb0..pull/489095/head))
Merge: [`b70fc3af95840a28ddbfc5c55ff38f1d92f1c906`](https://github.com/NixOS/nixpkgs/commit/b70fc3af95840a28ddbfc5c55ff38f1d92f1c906)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21922317131

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489095-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f98xg3z2s58n3zf2kl5493yx4qa1z6aa-librelane-3.0.0.dev50 \
  /nix/store/nw0fkmw0yd1wp2v7krv8838wz3mfw658-librelane-3.0.0.dev50-dist \
  /nix/store/w2d3vls3fblwjfqv35rqdzbsvx406bv2-openroad-26Q1 \
  /nix/store/svcjb1z894dz65j5cv3apcaczpydicgi-or-tools-9.15 \
  /nix/store/w06na0lzibxfpkls8m0yazdhy1i040i9-or-tools-9.15-python \
  /nix/store/fsjrw8k2wpfaa5fdzd0pfkgx5iaq0d61-scipopt-gcg-4.0.1 \
  /nix/store/jdzgzc50382mcgc9qamp6vdgaagryssm-scipopt-scip-10.0.1 \
  /nix/store/30nm7g2rqj43svf3hrah0cw10cvppc6y-scipopt-soplex-8.0.1 \
  /nix/store/7rf80j1y4xfq9nk6c3wsmmhn0yk944yk-scipopt-ug-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489095-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pxy02ck4nsl2yabv3ygkc1zmqixy9gj6-librelane-3.0.0.dev50 \
  /nix/store/snpcardl1zq1grcf0g3nfxh1vbdnvv4v-librelane-3.0.0.dev50-dist \
  /nix/store/nkj0ddi05bhks0mnh6nlzqj58k5hf5b6-openroad-26Q1 \
  /nix/store/zr7h8lchb6sji6yd8b0sihs0x148hc1y-or-tools-9.15 \
  /nix/store/7d47whq8pz23yh2dsmjbsf2i8rr3gxmd-or-tools-9.15-python \
  /nix/store/bww3bm4fsr64k5x59vywif7fmiv6ylnm-scipopt-gcg-4.0.1 \
  /nix/store/mdzwcvbbi674ylrhn3hs6jcrvsn8cjq7-scipopt-scip-10.0.1 \
  /nix/store/zrxsp02nrh1x60w2mfisjkav0x1z9azh-scipopt-soplex-8.0.1 \
  /nix/store/77wjk6h3ndlxvx7pxvpszdphlfcsi2sc-scipopt-ug-1.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489095-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m6672zgx1jk1kld2hdsa5r7cd0kzwza8-or-tools-9.15 \
  /nix/store/kjfmkq3fc2wvcrk3lpymc96cfdi5kpjn-or-tools-9.15-python \
  /nix/store/h4r221gcdr1r0b9rclhklm9xhqkrl7ih-scipopt-scip-10.0.1 \
  /nix/store/swmx6qjm5bx317ml7ryji3fkprkrazwi-scipopt-soplex-8.0.1 \
  /nix/store/pc5dwy33hvy99q79kh6k90p3jg6hngkf-scipopt-ug-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489095-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kfr16my2vm4601iw6ssrdgvpnkld3mvv-openroad-26Q1 \
  /nix/store/y1mcy3yxxpdgygs3sqix74aca72s8a5v-or-tools-9.15 \
  /nix/store/rnkaa1115kkqfk1s029qncgx7zxazphs-or-tools-9.15-python \
  /nix/store/arl5b60i7iss0bsxf7825dw3485mkly8-scipopt-scip-10.0.1 \
  /nix/store/lswzk3i696vdcx02i1qg813nkqqaia6h-scipopt-soplex-8.0.1 \
  /nix/store/qy3b8fbp0gh7giv8067ki83qr0gbjics-scipopt-ug-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- librelane
- librelane.dist
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- scipopt-gcg
- scipopt-scip
- scipopt-soplex
- scipopt-ug

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- librelane
- librelane.dist
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- scipopt-gcg
- scipopt-scip
- scipopt-soplex
- scipopt-ug

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- scipopt-scip
- scipopt-soplex
- scipopt-ug

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- scipopt-scip
- scipopt-soplex
- scipopt-ug
