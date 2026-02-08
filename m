From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.web3: 7.14.0 -> 7.14.1
Date: Sun, 08 Feb 2026 01:16:38 +0000
Message-ID: <487784.c3865886098@nixpkgs.nixlore.dev>
In-Reply-To: <487784@nixpkgs.nixlore.dev>
References: <487784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487784#issuecomment-3865886098
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487784`
Commit: [`e40519420d528c571a1c7405c967a3318d547866`](https://github.com/NixOS/nixpkgs/commit/e40519420d528c571a1c7405c967a3318d547866) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e40519420d528c571a1c7405c967a3318d547866..pull/487784/head))
Merge: [`890387006eb044b4892ab87570e60c27c3662925`](https://github.com/NixOS/nixpkgs/commit/890387006eb044b4892ab87570e60c27c3662925)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21789502636

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487784-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bdmmc46ivbnd2iisxxbqigkdhnl7v3gk-python3.13-web3-7.14.1 \
  /nix/store/spca7p5p65jnzssvv4g6cqjqnvsp2g0v-python3.13-web3-7.14.1-dist \
  /nix/store/kxa6kxxnlrg5incm0lr6gbs8ma1cq60w-python3.13-slither-analyzer-0.11.5 \
  /nix/store/g7xl4rb9k1akjzxswmlncbd6g8dkflsd-python3.13-slither-analyzer-0.11.5-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487784-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a9z5wjwz2qpxranaj2ac7fg55cd5b87m-python3.13-web3-7.14.1 \
  /nix/store/z95wgwb6fh1z9w3lhiydh1zc4p1irvay-python3.13-web3-7.14.1-dist \
  /nix/store/8vfl6b8fbnljn12jhn2v17z886w73faa-python3.13-slither-analyzer-0.11.5 \
  /nix/store/flfqk7cqfc9dgyixy8qpsz0g0ggybbdj-python3.13-slither-analyzer-0.11.5-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487784-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m9icdigncdi33328mxyzxnvmill9a2xk-python3.13-web3-7.14.1 \
  /nix/store/f6l5iza4vi9isf71wnsz02s3q9whvqsx-python3.13-web3-7.14.1-dist \
  /nix/store/jmp3w21awbwn5550m1dikxbqamv98cym-python3.13-slither-analyzer-0.11.5 \
  /nix/store/4nhs7kxrsp8shafh4n8l465vpqnn5fx5-python3.13-slither-analyzer-0.11.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487784-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bi7qigibgdmvp471kycyls35yk2x19q2-python3.13-web3-7.14.1 \
  /nix/store/azkql7zpji39ajksarms4y8h9fyy0lbc-python3.13-web3-7.14.1-dist \
  /nix/store/gscix3lz33j2a9xk39nppd4ckrpi73wx-python3.13-slither-analyzer-0.11.5 \
  /nix/store/zdin146b2w0qy25nbdgx8c6mv7nx16x6-python3.13-slither-analyzer-0.11.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.web3
- python313Packages.web3.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.web3
- python313Packages.web3.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.web3
- python313Packages.web3.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.web3
- python313Packages.web3.dist
