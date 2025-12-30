From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jobspy: 1.1.79 -> 1.1.82
Date: Tue, 30 Dec 2025 05:57:10 +0000
Message-ID: <475234.c3698388190@nixpkgs.nixlore.dev>
In-Reply-To: <475234@nixpkgs.nixlore.dev>
References: <475234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475234#issuecomment-3698388190
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475234`
Commit: [`66584745cbfe51aafb2503254751722d04c58572`](https://github.com/NixOS/nixpkgs/commit/66584745cbfe51aafb2503254751722d04c58572) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66584745cbfe51aafb2503254751722d04c58572..pull/475234/head))
Merge: [`ff2392a134b43659c9b19363dcd0904760112280`](https://github.com/NixOS/nixpkgs/commit/ff2392a134b43659c9b19363dcd0904760112280)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20589789749

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475234-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/gr14pzy9ain22pvpm2p3i0n1bdwmwdbs-python3.12-jobspy-1.1.82 \
  /nix/store/jya2x45mb92djkcqv67fhh6vdhqvawq4-python3.12-jobspy-1.1.82-dist \
  /nix/store/i0i0p6xmmz55p7yd11bfva20vhc3qmw2-python3.13-jobspy-1.1.82 \
  /nix/store/zjvj3gky7rjp3y923hd2nrd2h3vgyy2m-python3.13-jobspy-1.1.82-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475234-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lrzp8ycgxr8fm1ipxlk7b17s70xp0xd8-python3.12-jobspy-1.1.82 \
  /nix/store/4hhnz0qqbcidg2k7hdlj1cfja6jlr23x-python3.12-jobspy-1.1.82-dist \
  /nix/store/fx43k2p7s4y9hgd7n7i0sfh3mvd3388y-python3.13-jobspy-1.1.82 \
  /nix/store/lwfbwphqz57dylddlq9zmmz7mxpb37h8-python3.13-jobspy-1.1.82-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475234-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jq8hy94wviz5303709qfnaq6qb65d55s-python3.12-jobspy-1.1.82 \
  /nix/store/w69cgwk1a5c7vdsm8flyhsxxbds7m0xk-python3.12-jobspy-1.1.82-dist \
  /nix/store/vz4zl4fh3k2jzk7iscqy6n5fllb7gf43-python3.13-jobspy-1.1.82 \
  /nix/store/8sqf9wf946ag6miwdhbyrjb1g8d5kvri-python3.13-jobspy-1.1.82-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475234-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nm3dv4vq5xrgrv52c7r5g8nhz0hl6hs4-python3.12-jobspy-1.1.82 \
  /nix/store/dlhrqidl1ga6xwcp3amdiqgmff69jxwd-python3.12-jobspy-1.1.82-dist \
  /nix/store/jv849fxrlq5gf0c1vq7vxk6fnh0kggvr-python3.13-jobspy-1.1.82 \
  /nix/store/adwa84r5mdnfyzgnmnzr5x1wjhd00xpn-python3.13-jobspy-1.1.82-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.jobspy
- python312Packages.jobspy.dist
- python313Packages.jobspy
- python313Packages.jobspy.dist
