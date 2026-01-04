From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yolink-api: 0.6.0 -> 0.6.1
Date: Sun, 04 Jan 2026 16:16:47 +0000
Message-ID: <476639.c3708218766@nixpkgs.nixlore.dev>
In-Reply-To: <476639@nixpkgs.nixlore.dev>
References: <476639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476639#issuecomment-3708218766
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476639`
Commit: [`86deec4458a0d4b93d101f672c0434a5a300eed5`](https://github.com/NixOS/nixpkgs/commit/86deec4458a0d4b93d101f672c0434a5a300eed5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86deec4458a0d4b93d101f672c0434a5a300eed5..pull/476639/head))
Merge: [`a2488e0719b8da37813470cbf19eac8a6b4ca04a`](https://github.com/NixOS/nixpkgs/commit/a2488e0719b8da37813470cbf19eac8a6b4ca04a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20695632523

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476639-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n201d0dfn3dwg3vfsiwpl8l9vq2yd4na-homeassistant-test-yolink-2025.12.5 \
  /nix/store/6y7qfapjgd5k3pcibf7qlfdfi1s6g2na-python3.13-yolink-api-0.6.1 \
  /nix/store/srqrdazfh408120a31ww8j7lv45rkh8a-python3.13-yolink-api-0.6.1-dist \
  /nix/store/yvg49w06l51i3jpn6003rqk48pkkfqph-python3.14-yolink-api-0.6.1 \
  /nix/store/n0n5syq6c5ns70kapzsvxnv7xxfyr8qq-python3.14-yolink-api-0.6.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476639-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rs7ihwfpic5p53q5c1zahr9vjkw37w0h-homeassistant-test-yolink-2025.12.5 \
  /nix/store/b1ga5kbx7rciw0g6kvkhv7fll36k8zxr-python3.13-yolink-api-0.6.1 \
  /nix/store/2rcx0sl6lfv29k4znjwk7sq9gys8bj88-python3.13-yolink-api-0.6.1-dist \
  /nix/store/yd18qzfp41kccwa5dk2sqnza1y6fsz7z-python3.14-yolink-api-0.6.1 \
  /nix/store/wkhnbbpd5y3m5sqvyd6gkapy1zrlc2r7-python3.14-yolink-api-0.6.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476639-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6nymyynwp7s10mc7cv08bnfx0gwhxpry-python3.13-yolink-api-0.6.1 \
  /nix/store/6kqkc052x0j3r9mw1iry3m5c7vkg8n5k-python3.13-yolink-api-0.6.1-dist \
  /nix/store/mmn468gfmprvcpvimas1f3q4r6n48ykh-python3.14-yolink-api-0.6.1 \
  /nix/store/6n58sqqs30p5f71548j4dpkj83pfx5hg-python3.14-yolink-api-0.6.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476639-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4xvz3lrqx7rh0g8r9kjx8g0wixhkjhyw-python3.13-yolink-api-0.6.1 \
  /nix/store/7pkd6nx7ycbkarj74rs1i1dx3ijdrw6n-python3.13-yolink-api-0.6.1-dist \
  /nix/store/lhq4b9jay0lz02xlxjv4algqsajd2xi7-python3.14-yolink-api-0.6.1 \
  /nix/store/c76a7x0hpm1q9miiqqx9pqns7qk0z8k9-python3.14-yolink-api-0.6.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.yolink
- python313Packages.yolink-api
- python313Packages.yolink-api.dist
- python314Packages.yolink-api
- python314Packages.yolink-api.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.yolink
- python313Packages.yolink-api
- python313Packages.yolink-api.dist
- python314Packages.yolink-api
- python314Packages.yolink-api.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.yolink-api
- python313Packages.yolink-api.dist
- python314Packages.yolink-api
- python314Packages.yolink-api.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.yolink-api
- python313Packages.yolink-api.dist
- python314Packages.yolink-api
- python314Packages.yolink-api.dist
