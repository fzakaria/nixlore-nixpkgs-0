From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awslambdaric: fix src hash
Date: Sun, 04 Jan 2026 16:50:31 +0000
Message-ID: <475420.c3708243209@nixpkgs.nixlore.dev>
In-Reply-To: <475420@nixpkgs.nixlore.dev>
References: <475420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475420#issuecomment-3708243209
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475420`
Commit: [`7edf252bcae2c3d9d8e74264da903582627a79c0`](https://github.com/NixOS/nixpkgs/commit/7edf252bcae2c3d9d8e74264da903582627a79c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7edf252bcae2c3d9d8e74264da903582627a79c0..pull/475420/head))
Merge: [`991068ccfc007562f7490f22af6083fcca297b21`](https://github.com/NixOS/nixpkgs/commit/991068ccfc007562f7490f22af6083fcca297b21)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20696026649

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475420-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2g1pqmqbfvpslp3x10c4haapl8b3xwwc-python3.13-awslambdaric-3.1.1 \
  /nix/store/7q34d7pz2nb4n9149ja59fiwh1w7ix77-python3.13-awslambdaric-3.1.1-dist \
  /nix/store/8s0hszrk5kpqb83wck5xavkfcc23113g-python3.14-awslambdaric-3.1.1 \
  /nix/store/pq3pir5g2d4lrn3gbigyf4lg1w2f7g06-python3.14-awslambdaric-3.1.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475420-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c1s7gbq6kcss1x2p0mma291piwpfd7c7-python3.13-awslambdaric-3.1.1 \
  /nix/store/yfv3khmlz6vm9nykha40l6qn4mfpxx5a-python3.13-awslambdaric-3.1.1-dist \
  /nix/store/f951jf7csjzf4wdd3nw0yv5mmzxaaq17-python3.14-awslambdaric-3.1.1 \
  /nix/store/43l4vps82vgc3q2w4wfijcsn0bq22lll-python3.14-awslambdaric-3.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.awslambdaric
- python313Packages.awslambdaric.dist
- python314Packages.awslambdaric
- python314Packages.awslambdaric.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.awslambdaric
- python313Packages.awslambdaric.dist
- python314Packages.awslambdaric
- python314Packages.awslambdaric.dist
