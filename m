From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiberry: 8.1.6 -> 8.3.0
Date: Sat, 13 Jun 2026 14:25:37 +0000
Message-ID: <531337.c4698792167@nixpkgs.nixlore.dev>
In-Reply-To: <531337@nixpkgs.nixlore.dev>
References: <531337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531337#issuecomment-4698792167
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531337`
Commit: [`b0ccf5046380409c651f5e18bf651920d0207091`](https://github.com/NixOS/nixpkgs/commit/b0ccf5046380409c651f5e18bf651920d0207091) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0ccf5046380409c651f5e18bf651920d0207091..pull/531337/head))
Merge: [`2b36419aa773c3c31ea37d5663fce0b76f7e5dfa`](https://github.com/NixOS/nixpkgs/commit/2b36419aa773c3c31ea37d5663fce0b76f7e5dfa)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27469204543/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zcyzx4gpk0gy40l4rq6ybi0p377yy26j-amiberry-8.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mnxw2bf7dbmmizkmwsdp4ymx5kqbrz2f-amiberry-8.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- amiberry

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- amiberry

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
