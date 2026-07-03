From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsteg: 0.2.13 -> 0.2.14
Date: Fri, 03 Jul 2026 10:53:15 +0000
Message-ID: <538082.c4875414414@nixpkgs.nixlore.dev>
In-Reply-To: <538082@nixpkgs.nixlore.dev>
References: <538082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538082#issuecomment-4875414414
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538082`
Commit: [`0c62a88e766b591f1c29f23f922f7d5608c8ece4`](https://github.com/NixOS/nixpkgs/commit/0c62a88e766b591f1c29f23f922f7d5608c8ece4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c62a88e766b591f1c29f23f922f7d5608c8ece4..pull/538082/head))
Merge: [`8714461f8feb7a739db5c4da1b36100475941717`](https://github.com/NixOS/nixpkgs/commit/8714461f8feb7a739db5c4da1b36100475941717)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28655614192/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7cxps6lmb7gvs0vyqpwrs3zd11ihh062-zsteg-0.2.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h6qyh1d8asd905b0dq7csnmailm5jy2j-zsteg-0.2.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/r9sm3iplhl8n3ixzqdppaqp01l43lf3a-zsteg-0.2.14
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- zsteg

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zsteg

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- zsteg
