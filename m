From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns: 5.1.3 -> 5.1.4
Date: Thu, 06 Aug 2026 14:00:22 +0000
Message-ID: <549872.c5205665291@nixpkgs.nixlore.dev>
In-Reply-To: <549872@nixpkgs.nixlore.dev>
References: <549872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549872#issuecomment-5205665291
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549872`
Commit: [`dc413eb4aaeaa8a822b77c80a8aa72b96e84aab1`](https://github.com/NixOS/nixpkgs/commit/dc413eb4aaeaa8a822b77c80a8aa72b96e84aab1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc413eb4aaeaa8a822b77c80a8aa72b96e84aab1..pull/549872/head))
Merge: [`53c7b715a4904acbc96403af1644251d233fbb4b`](https://github.com/NixOS/nixpkgs/commit/53c7b715a4904acbc96403af1644251d233fbb4b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31107649236/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6sl4mh7ij7dwdm7dfsvin2pwzd0gki65-pdns-5.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qx9wdx78ji49330xqzlpbz2qfhls2phx-pdns-5.1.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pdns

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pdns

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
