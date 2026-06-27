From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: 1.300069.0 -> 1.300070.0
Date: Sat, 27 Jun 2026 03:40:14 +0000
Message-ID: <535893.c4815077017@nixpkgs.nixlore.dev>
In-Reply-To: <535893@nixpkgs.nixlore.dev>
References: <535893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535893#issuecomment-4815077017
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535893`
Commit: [`9d197b6f88596205cbeddc08df863de4b7ff0e65`](https://github.com/NixOS/nixpkgs/commit/9d197b6f88596205cbeddc08df863de4b7ff0e65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d197b6f88596205cbeddc08df863de4b7ff0e65..pull/535893/head))
Merge: [`4e2f1f962c4ebae2f8a023d79d5a4ed191c7012d`](https://github.com/NixOS/nixpkgs/commit/4e2f1f962c4ebae2f8a023d79d5a4ed191c7012d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28277082425/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pgpr3ph6658cgjjj527z2y31b17yb21p-amazon-cloudwatch-agent-1.300070.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/aw0hav5r9903ygmd77dg3vbp8lh0g9sw-amazon-cloudwatch-agent-1.300070.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- amazon-cloudwatch-agent

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- amazon-cloudwatch-agent

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- amazon-cloudwatch-agent

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- amazon-cloudwatch-agent
