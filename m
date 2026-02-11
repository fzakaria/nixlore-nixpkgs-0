From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.intellifire4py: 4.2.1 -> 4.4.0
Date: Wed, 11 Feb 2026 20:47:08 +0000
Message-ID: <489456.c3887101896@nixpkgs.nixlore.dev>
In-Reply-To: <489456@nixpkgs.nixlore.dev>
References: <489456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489456#issuecomment-3887101896
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489456`
Commit: [`32cfe73dc3ae6e86346de6e1f9c73b7c80e0dd6b`](https://github.com/NixOS/nixpkgs/commit/32cfe73dc3ae6e86346de6e1f9c73b7c80e0dd6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32cfe73dc3ae6e86346de6e1f9c73b7c80e0dd6b..pull/489456/head))
Merge: [`733451fe8ac9e16117fa52f240549c32e6de75c3`](https://github.com/NixOS/nixpkgs/commit/733451fe8ac9e16117fa52f240549c32e6de75c3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21922063831

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489456-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/278ff783lqc6dd875chrj0mcjwl9sxdn-python3.13-intellifire4py-4.4.0 \
  /nix/store/vibw7mkfv7j7lnc4msprph5azjk3k3fl-python3.13-intellifire4py-4.4.0-dist \
  /nix/store/3qdim3yp22kwbyhjm4r7ghg3vddi1snv-python3.14-intellifire4py-4.4.0 \
  /nix/store/829b9fcy36w7ng2cwhyb6v6jcg4i0vnx-python3.14-intellifire4py-4.4.0-dist \
  /nix/store/5v5l2xcqyh1i091r731888vxg99lc0cy-homeassistant-test-intellifire-2026.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489456-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/b554wmhyf145qyp9mx84i3jam3a1001i-python3.13-intellifire4py-4.4.0 \
  /nix/store/iqbm99p5gprymncgz82gaax5sy8qqdji-python3.13-intellifire4py-4.4.0-dist \
  /nix/store/qp2j6mwwd2n1c4s034rrsc0d22p85ll2-python3.14-intellifire4py-4.4.0 \
  /nix/store/ixgixciwwda28wmfaz6ja0yzlj5ny4vz-python3.14-intellifire4py-4.4.0-dist \
  /nix/store/jq32lqbag1f7axz1q39vjgnm31p7a7q3-homeassistant-test-intellifire-2026.2.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489456-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mhnqx64njrganiwvabalz33fhr05aqry-python3.13-intellifire4py-4.4.0 \
  /nix/store/ybpc23g7i8qs0sj392j6yam6ln3x36s7-python3.13-intellifire4py-4.4.0-dist \
  /nix/store/ay9x1dw6lg376b7wylf1i38i576a22p2-python3.14-intellifire4py-4.4.0 \
  /nix/store/lcbr7djssysamr74yl6pqirqp06ki87r-python3.14-intellifire4py-4.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489456-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p9df4nr73b18z3k252b1qyyhq269zy0r-python3.13-intellifire4py-4.4.0 \
  /nix/store/4m0g1s40zbds1wnvnf21rhj2yj0z6xrw-python3.13-intellifire4py-4.4.0-dist \
  /nix/store/6vz46q3pm1m5jdlxladn341ghvjdv1jl-python3.14-intellifire4py-4.4.0 \
  /nix/store/1ay2c6wikm50gc149ja9manm9gs1rpk8-python3.14-intellifire4py-4.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.intellifire4py
- python313Packages.intellifire4py.dist
- python314Packages.intellifire4py
- python314Packages.intellifire4py.dist
- tests.home-assistant-component-tests.intellifire

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.intellifire4py
- python313Packages.intellifire4py.dist
- python314Packages.intellifire4py
- python314Packages.intellifire4py.dist
- tests.home-assistant-component-tests.intellifire

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.intellifire4py
- python313Packages.intellifire4py.dist
- python314Packages.intellifire4py
- python314Packages.intellifire4py.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.intellifire4py
- python313Packages.intellifire4py.dist
- python314Packages.intellifire4py
- python314Packages.intellifire4py.dist
