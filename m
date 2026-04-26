From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lizard: 1.21.6 -> 1.22.1
Date: Sun, 26 Apr 2026 19:59:43 +0000
Message-ID: <513632.c4322879064@nixpkgs.nixlore.dev>
In-Reply-To: <513632@nixpkgs.nixlore.dev>
References: <513632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513632#issuecomment-4322879064
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513632`
Commit: [`1b7fc1d90a92b281779c1971e8a238a5b6893f2b`](https://github.com/NixOS/nixpkgs/commit/1b7fc1d90a92b281779c1971e8a238a5b6893f2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b7fc1d90a92b281779c1971e8a238a5b6893f2b..pull/513632/head))
Merge: [`ceb7fcfd9f9a93ee06566c1b69c66bb7962d54a2`](https://github.com/NixOS/nixpkgs/commit/ceb7fcfd9f9a93ee06566c1b69c66bb7962d54a2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24965610338

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513632-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c9lvhymp1d8f7lj91xadlk5awmcvkd6k-python3.13-lizard-1.22.1 \
  /nix/store/nk83f8wfakbaaq9dsffdzldg87baash4-python3.13-lizard-1.22.1-dist \
  /nix/store/73h0l0m48lkqw2r2vkkgkpqgilvfp8pr-python3.14-lizard-1.22.1 \
  /nix/store/fwkmprqj0bp0n9ra5xllnibx91108vxs-python3.14-lizard-1.22.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513632-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dhnfhmxv2cabvzqz1k0pdp043wf7y34z-python3.13-lizard-1.22.1 \
  /nix/store/hvmzdgzlsr7v8q7ibfl9ip0pj9qczg0b-python3.13-lizard-1.22.1-dist \
  /nix/store/csbm975mhy11hx7ffzxyidr33cbvb32x-python3.14-lizard-1.22.1 \
  /nix/store/fqf79bcrfj96yy0l06ll93x1jn02hjhn-python3.14-lizard-1.22.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513632-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hnncpn1w4r7bbbz8s3mz3s4z4v3kxw39-python3.13-lizard-1.22.1 \
  /nix/store/dhfj56p33mds4c0gi56pmj1gvsb8ysyi-python3.13-lizard-1.22.1-dist \
  /nix/store/kk2al0hdkw8b5hqjrwxxisz32bdxyigr-python3.14-lizard-1.22.1 \
  /nix/store/sh6n4876cxc41bj1hjcrk479l3q5kypv-python3.14-lizard-1.22.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513632-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wrw33wyy33hjyg3z3gir3nihq8aml40q-python3.13-lizard-1.22.1 \
  /nix/store/2q2k8rp6zxhj8f21523ybq6g5zm26077-python3.13-lizard-1.22.1-dist \
  /nix/store/3hq9pbw6hfpchzsmgj7llhdff3a3sacl-python3.14-lizard-1.22.1 \
  /nix/store/921lbybgw7yjdgrnxfykki4fzimjk9gy-python3.14-lizard-1.22.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.lizard
- python313Packages.lizard.dist
- python314Packages.lizard
- python314Packages.lizard.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.lizard
- python313Packages.lizard.dist
- python314Packages.lizard
- python314Packages.lizard.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.lizard
- python313Packages.lizard.dist
- python314Packages.lizard
- python314Packages.lizard.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.lizard
- python313Packages.lizard.dist
- python314Packages.lizard
- python314Packages.lizard.dist
