From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse-lts: 26.3.15.4-lts -> 26.3.17.4-lts
Date: Sat, 04 Jul 2026 12:52:50 +0000
Message-ID: <538142.c4882065415@nixpkgs.nixlore.dev>
In-Reply-To: <538142@nixpkgs.nixlore.dev>
References: <538142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538142#issuecomment-4882065415
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538142`
Commit: [`c67d60408f13df42653b39bfe290ab7a19c8c4a4`](https://github.com/NixOS/nixpkgs/commit/c67d60408f13df42653b39bfe290ab7a19c8c4a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c67d60408f13df42653b39bfe290ab7a19c8c4a4..pull/538142/head))
Merge: [`580d37e1dfb3ceafc652a009cf030f1ea86c8565`](https://github.com/NixOS/nixpkgs/commit/580d37e1dfb3ceafc652a009cf030f1ea86c8565)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28698477101/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1jpiwzjwhg4zy2v4g8bycjx5aqgivhcd-clickhouse-26.3.17.4-lts
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lrn38sj3h6h9bcpv9zpbfm1i1p56lb3d-clickhouse-26.3.17.4-lts
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- clickhouse-lts

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- clickhouse-lts

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- clickhouse-lts
