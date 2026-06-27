From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidsoap: fix hash
Date: Sat, 27 Jun 2026 15:46:24 +0000
Message-ID: <534122.c4818911930@nixpkgs.nixlore.dev>
In-Reply-To: <534122@nixpkgs.nixlore.dev>
References: <534122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534122#issuecomment-4818911930
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 534122`
Commit: [`c42e8a4fb9a5a6419ce2ae7973c6237fa40906ae`](https://github.com/NixOS/nixpkgs/commit/c42e8a4fb9a5a6419ce2ae7973c6237fa40906ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c42e8a4fb9a5a6419ce2ae7973c6237fa40906ae..pull/534122/head))
Merge: [`afb3ec69dcd74c9f3f764c9e66e713e0e1dd3c48`](https://github.com/NixOS/nixpkgs/commit/afb3ec69dcd74c9f3f764c9e66e713e0e1dd3c48)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28293826055/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/s1z5h661nyvfbjqki6pl1nvgzp6ghq0g-liquidsoap-2.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gdkzlihnaqh4asia9qwzb01d7nrky215-liquidsoap-2.4.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- liquidsoap

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- liquidsoap

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
