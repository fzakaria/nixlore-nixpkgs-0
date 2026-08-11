From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpauth: 2.6.4 -> 2.6.5
Date: Tue, 11 Aug 2026 15:21:13 +0000
Message-ID: <551498.c5255148806@nixpkgs.nixlore.dev>
In-Reply-To: <551498@nixpkgs.nixlore.dev>
References: <551498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551498#issuecomment-5255148806
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 551498`
Commit: [`c924a09ab314c062f31a0929b50574028e24be4d`](https://github.com/NixOS/nixpkgs/commit/c924a09ab314c062f31a0929b50574028e24be4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c924a09ab314c062f31a0929b50574028e24be4d..pull/551498/head))
Merge: [`d9648d2658fcd51ad28d292fb29d9e6e95db3ba0`](https://github.com/NixOS/nixpkgs/commit/d9648d2658fcd51ad28d292fb29d9e6e95db3ba0)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31505124434/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/027k0my006kw7yiypsza020gxkg2jh9a-gpclient-2.6.5 \
  /nix/store/vl9g31bqsakhxw1g9fdpvrrgz7zprlly-gpauth-2.6.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gdsiavhglzfvbhwsxd9iiicv21akwphj-gpauth-2.6.5 \
  /nix/store/yymir7m6wnyamwxvw13hxfwdazxnnnad-gpclient-2.6.5
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- gpauth
- gpclient

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- gpauth
- gpclient

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- gpauth
- gpclient
