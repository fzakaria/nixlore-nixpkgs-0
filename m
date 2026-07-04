From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xclock: 1.1.1 -> 1.2.0
Date: Sat, 04 Jul 2026 06:43:21 +0000
Message-ID: <538305.c4881011794@nixpkgs.nixlore.dev>
In-Reply-To: <538305@nixpkgs.nixlore.dev>
References: <538305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538305#issuecomment-4881011794
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538305`
Commit: [`186834db39ea905e5ff7a0bbad96ff2031a34174`](https://github.com/NixOS/nixpkgs/commit/186834db39ea905e5ff7a0bbad96ff2031a34174) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/186834db39ea905e5ff7a0bbad96ff2031a34174..pull/538305/head))
Merge: [`6bb53d0d7ca93cf99f78595930df96c5ff44cb67`](https://github.com/NixOS/nixpkgs/commit/6bb53d0d7ca93cf99f78595930df96c5ff44cb67)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28698007544/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/n0jlnrg1bqxv19zgcj1mb33a1asf66rs-xclock-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qlqba2yf7nq7zcy9b944glq6zl8x1rzq-xclock-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/a7v9sh6zyx0barn42hx57rv2c0304h94-xclock-1.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- xclock

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- xclock

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- xclock
