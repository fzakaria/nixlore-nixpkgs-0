From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twilio: fix tests on Python 3.14
Date: Mon, 25 May 2026 15:25:42 +0000
Message-ID: <524031.c4535364467@nixpkgs.nixlore.dev>
In-Reply-To: <524031@nixpkgs.nixlore.dev>
References: <524031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524031#issuecomment-4535364467
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524031`
Commit: [`e6e56ad7a7b16d12ede175f890536e6c35911d44`](https://github.com/NixOS/nixpkgs/commit/e6e56ad7a7b16d12ede175f890536e6c35911d44) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6e56ad7a7b16d12ede175f890536e6c35911d44..pull/524031/head))
Merge: [`c743d6391fd7247b8d18438a7f615e3697c88792`](https://github.com/NixOS/nixpkgs/commit/c743d6391fd7247b8d18438a7f615e3697c88792)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/26407363439

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524031-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/78cm2q37cz73960k0f059yh6zwf8v93a-authentik-2025.12.5 \
  /nix/store/y76r4zxim2fydk9v89585sx2lfws7q5d-python3.13-twilio-9.10.9 \
  /nix/store/jbjkppaypgg45lrxsg1k2dg292wpvwrw-python3.13-twilio-9.10.9-dist \
  /nix/store/ycmfxx2zx67yfwj36ick458svsiiffmy-python3.14-twilio-9.10.9 \
  /nix/store/fhm907f6q5q59mnfvr78nav0nq733w05-python3.14-twilio-9.10.9-dist \
  /nix/store/7jph0mgas6l8r4vny824vk32w0f6yjs2-homeassistant-test-twilio-2026.5.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524031-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xsji7h0q43ww8kk0f36490rfcbbxxxki-authentik-2025.12.5 \
  /nix/store/4m4qsgs09qvdv5ywans2v1n4xwq6alsp-python3.13-twilio-9.10.9 \
  /nix/store/sqdgs4kqshsf4yazkdyjjwwaj86agzgp-python3.13-twilio-9.10.9-dist \
  /nix/store/cwfbiljc8c8scn3pmcbivliin8wz98d5-python3.14-twilio-9.10.9 \
  /nix/store/hqc9drcfwdb9mnih1vssm2q3cwyn3a5f-python3.14-twilio-9.10.9-dist \
  /nix/store/ngmgiykibxdwsrpd90g5k0icfbfkh3yh-homeassistant-test-twilio-2026.5.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524031-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rk2m16fgdq0fbhfm4c8ynvby6khwwk66-python3.13-twilio-9.10.9 \
  /nix/store/9i327x7y9pzanw1w3h0xr98f7iswvnsl-python3.13-twilio-9.10.9-dist \
  /nix/store/nf50baqmn4g2axm8y83m1aqv3zwf5zhd-python3.14-twilio-9.10.9 \
  /nix/store/y0i8fq5m0b29frk8nksz11wjr8438zzb-python3.14-twilio-9.10.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524031-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/31i9cq28v14y47sdkyn35q02yia7lzys-python3.13-twilio-9.10.9 \
  /nix/store/0kmk1fh900hwqzn8wvq8imxpwsy107d7-python3.13-twilio-9.10.9-dist \
  /nix/store/dq4ccs0gy7pyix1zk9wmdkkdvvs8yff9-python3.14-twilio-9.10.9 \
  /nix/store/g8d52rm9lv5fprb1v05j0812h7kkg0bj-python3.14-twilio-9.10.9-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- authentik
- python313Packages.twilio
- python314Packages.twilio
- tests.home-assistant-components.twilio

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- authentik
- python313Packages.twilio
- python314Packages.twilio
- tests.home-assistant-components.twilio

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.twilio
- python314Packages.twilio

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.twilio
- python314Packages.twilio
