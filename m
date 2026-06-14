From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: 668 -> 675
Date: Sun, 14 Jun 2026 15:12:41 +0000
Message-ID: <531674.c4702149351@nixpkgs.nixlore.dev>
In-Reply-To: <531674@nixpkgs.nixlore.dev>
References: <531674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531674#issuecomment-4702149351
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531674`
Commit: [`38661e396108d49fa6d5b5df5c0530ae1aef5a27`](https://github.com/NixOS/nixpkgs/commit/38661e396108d49fa6d5b5df5c0530ae1aef5a27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38661e396108d49fa6d5b5df5c0530ae1aef5a27..pull/531674/head))
Merge: [`b20069e1cef49442212902f6a451a662ce72b603`](https://github.com/NixOS/nixpkgs/commit/b20069e1cef49442212902f6a451a662ce72b603)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27502437719/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/82axib80jmqpvj81vxm58j4mr1q610vm-hydrus-673 \
  /nix/store/pra3593p91ljm9dmnr0lnphnwcjkq93x-hydrus-673-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fgcp07izzng6pqy9c369vlcc29pnfaxl-hydrus-673 \
  /nix/store/5g3h5pxda090aljchlibvfabmmgkx9hv-hydrus-673-doc
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- hydrus

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- hydrus

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- hydrus
