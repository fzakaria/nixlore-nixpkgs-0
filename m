From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.invocations: fix build
Date: Sun, 26 Apr 2026 20:40:35 +0000
Message-ID: <513198.c4322953010@nixpkgs.nixlore.dev>
In-Reply-To: <513198@nixpkgs.nixlore.dev>
References: <513198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513198#issuecomment-4322953010
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513198`
Commit: [`bc90586d192bc8a65fffcd936c164fdb9dd3629a`](https://github.com/NixOS/nixpkgs/commit/bc90586d192bc8a65fffcd936c164fdb9dd3629a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc90586d192bc8a65fffcd936c164fdb9dd3629a..pull/513198/head))
Merge: [`0edea0e71f01fcfd71f7488658d8ce59fc011a72`](https://github.com/NixOS/nixpkgs/commit/0edea0e71f01fcfd71f7488658d8ce59fc011a72)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24966007939

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513198-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nffr1cbrdvs7lc565lwgcva9p2nkds99-python3.13-invocations-4.0.2 \
  /nix/store/4vmxw6324f50x782p77l1vv2qsj3ihx6-python3.13-invocations-4.0.2-dist \
  /nix/store/kqmm2jsglxm5l9wpy7hvf5xw1jk4pkqq-python3.14-invocations-4.0.2 \
  /nix/store/vryw0ckzfciqc2vyf0a4wjxxygl5qrva-python3.14-invocations-4.0.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513198-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rg7ha6gp3k70mk431qhxxh38rw183zhj-python3.13-invocations-4.0.2 \
  /nix/store/ig1w66b6y8im6qcv860rfxlb1fmkdhcp-python3.13-invocations-4.0.2-dist \
  /nix/store/9fms0dhcay0mscpx650qyca6hlh2wzzf-python3.14-invocations-4.0.2 \
  /nix/store/8j7lfi6viqkmyww8y6ad75213qa62rir-python3.14-invocations-4.0.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513198-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mndvwhvqfr5zc21ym89y7sq8k0cqv0hv-python3.13-invocations-4.0.2 \
  /nix/store/n2msj0d1nlgb1fvdp8aalvjx2nmxyga9-python3.13-invocations-4.0.2-dist \
  /nix/store/fz1rzsijgzd7mxpab1vh33lh3q4m6kyj-python3.14-invocations-4.0.2 \
  /nix/store/pqvdpk9m7x57b03a43m6dvn1vp8n3j3j-python3.14-invocations-4.0.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513198-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dnrqm3l3a1y5drvm62bimh1s4sab9ax3-python3.13-invocations-4.0.2 \
  /nix/store/vcddhgcfc2j29rnyq498a2cm869avxfv-python3.13-invocations-4.0.2-dist \
  /nix/store/5ls63fiq1q47sd97krg60skq77bjrxi5-python3.14-invocations-4.0.2 \
  /nix/store/mljg74s62rdkly443hkmpzjwp82dkbg7-python3.14-invocations-4.0.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.invocations
- python313Packages.invocations.dist
- python314Packages.invocations
- python314Packages.invocations.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.invocations
- python313Packages.invocations.dist
- python314Packages.invocations
- python314Packages.invocations.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.invocations
- python313Packages.invocations.dist
- python314Packages.invocations
- python314Packages.invocations.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.invocations
- python313Packages.invocations.dist
- python314Packages.invocations
- python314Packages.invocations.dist
