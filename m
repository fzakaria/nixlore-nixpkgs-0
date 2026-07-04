From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: 1.67 -> 1.68
Date: Sat, 04 Jul 2026 08:15:38 +0000
Message-ID: <538284.c4881260287@nixpkgs.nixlore.dev>
In-Reply-To: <538284@nixpkgs.nixlore.dev>
References: <538284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538284#issuecomment-4881260287
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538284`
Commit: [`e2a018f431fbb4d7de801e8af5bbb23608f30bdc`](https://github.com/NixOS/nixpkgs/commit/e2a018f431fbb4d7de801e8af5bbb23608f30bdc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2a018f431fbb4d7de801e8af5bbb23608f30bdc..pull/538284/head))
Merge: [`452053e7a5b2bb95876a502d48a0b45dfedbe602`](https://github.com/NixOS/nixpkgs/commit/452053e7a5b2bb95876a502d48a0b45dfedbe602)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28700135131/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kg04mcz90zv0yl9av3a4097xnnsqm0ys-decker-1.68
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/sasj5d0pa1mxvn26xrbfk4zqs8xqdqg8-decker-1.68
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/497rh3q68add5x98kxs3c78gr31qijcw-decker-1.68
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- decker

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- decker

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- decker
