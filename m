From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ttn-client: 1.2.3 -> 1.3.0
Date: Sun, 29 Mar 2026 02:13:23 +0000
Message-ID: <504421.c4149241325@nixpkgs.nixlore.dev>
In-Reply-To: <504421@nixpkgs.nixlore.dev>
References: <504421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504421#issuecomment-4149241325
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504421`
Commit: [`ba0a2f65cbd39ca86fae40eb159fa92f2786760f`](https://github.com/NixOS/nixpkgs/commit/ba0a2f65cbd39ca86fae40eb159fa92f2786760f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba0a2f65cbd39ca86fae40eb159fa92f2786760f..pull/504421/head))
Merge: [`7904e297b5e3e69a372a2e923e0c02a630e9d6fc`](https://github.com/NixOS/nixpkgs/commit/7904e297b5e3e69a372a2e923e0c02a630e9d6fc)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23699224366

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504421-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/80gk97wpj0kanf2zdrbg8hzd00y0di0y-python3.13-ttn-client-1.3.0 \
  /nix/store/hb13vn2has12x4l1z6yb9p6y8y637v1k-python3.13-ttn-client-1.3.0-dist \
  /nix/store/xf17cav0m5mirjz18yvr9izssfsnsw1n-python3.14-ttn-client-1.3.0 \
  /nix/store/v84xd4pwinxx1lglba6cx65j6j9a7x2m-python3.14-ttn-client-1.3.0-dist \
  /nix/store/6q2glkcq41lixr2xaskp4iz2dm5fja3p-homeassistant-test-thethingsnetwork-2026.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504421-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/91z1x17ky8dqc3yzvrhwp93hqm6yfyiv-python3.13-ttn-client-1.3.0 \
  /nix/store/k724k8nnyg5inngm1cr2r6rk8ssw9874-python3.13-ttn-client-1.3.0-dist \
  /nix/store/n51pnrhm4ynr8isfxfkk1wrvj6q7dcxg-python3.14-ttn-client-1.3.0 \
  /nix/store/a6hk7na158dwksyk7dvx1f8c2qqmvc9a-python3.14-ttn-client-1.3.0-dist \
  /nix/store/p3s94y7j4z12g860s554z6l30ccz70jr-homeassistant-test-thethingsnetwork-2026.3.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504421-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9a0v04qz4m32zbaca3da19jwxjlpzpcl-python3.13-ttn-client-1.3.0 \
  /nix/store/i1g9qa89jjshq6504f5vvsalfaxm0cbf-python3.13-ttn-client-1.3.0-dist \
  /nix/store/vdmbjs87vacrnggf2qc7s86pzpcwil2g-python3.14-ttn-client-1.3.0 \
  /nix/store/a30vpfcf5gifm08inqxsmrijfi97z25r-python3.14-ttn-client-1.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.ttn-client
- python313Packages.ttn-client.dist
- python314Packages.ttn-client
- python314Packages.ttn-client.dist
- tests.home-assistant-component-tests.thethingsnetwork

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.ttn-client
- python313Packages.ttn-client.dist
- python314Packages.ttn-client
- python314Packages.ttn-client.dist
- tests.home-assistant-component-tests.thethingsnetwork

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.ttn-client
- python313Packages.ttn-client.dist
- python314Packages.ttn-client
- python314Packages.ttn-client.dist
