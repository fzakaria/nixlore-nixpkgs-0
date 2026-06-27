From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy-ui: use pnpm_11
Date: Sat, 27 Jun 2026 08:09:09 +0000
Message-ID: <535914.c4816008242@nixpkgs.nixlore.dev>
In-Reply-To: <535914@nixpkgs.nixlore.dev>
References: <535914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535914#issuecomment-4816008242
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535914`
Commit: [`dc50dcfdead7beb457498c99b35a35374fedfc20`](https://github.com/NixOS/nixpkgs/commit/dc50dcfdead7beb457498c99b35a35374fedfc20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc50dcfdead7beb457498c99b35a35374fedfc20..pull/535914/head))
Merge: [`96dcae7a0f2b4364e228a7fd19b98524564aef59`](https://github.com/NixOS/nixpkgs/commit/96dcae7a0f2b4364e228a7fd19b98524564aef59)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28282793272/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ffi1qgjvpw0jy7qykdhw7qj8cnmrx5ay-lemmy-ui-0.19.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3pycg0ygp9r7vcrri42k0zgym83lv700-lemmy-ui-0.19.19
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- lemmy-ui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- lemmy-ui

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- lemmy-ui

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- lemmy-ui
