From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxish: init at 0.1.0
Date: Mon, 31 Aug 2026 10:36:57 +0000
Message-ID: <555809.c5477125275@nixpkgs.nixlore.dev>
In-Reply-To: <555809@nixpkgs.nixlore.dev>
References: <555809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555809#issuecomment-5477125275
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555809`
Commit: [`2f0adaba59d88debb0815a63ff3d6a63891fe315`](https://github.com/NixOS/nixpkgs/commit/2f0adaba59d88debb0815a63ff3d6a63891fe315) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f0adaba59d88debb0815a63ff3d6a63891fe315..pull/555809/head))
Merge: [`7298f4ab9c5e154c3d2b46d0fbe518b46d05b746`](https://github.com/NixOS/nixpkgs/commit/7298f4ab9c5e154c3d2b46d0fbe518b46d05b746)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/33382586999/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/04bxc3fvqcj5wdk34x4vw8kvgshyk3w5-oxish-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/qs4929wx3bpmy80jck6mf70f6hf9kdbh-oxish-0.1.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- oxish

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- oxish

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- oxish
