From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.4.6 -> 0.4.10
Date: Wed, 19 Aug 2026 07:46:25 +0000
Message-ID: <554205.c5339078021@nixpkgs.nixlore.dev>
In-Reply-To: <554205@nixpkgs.nixlore.dev>
References: <554205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554205#issuecomment-5339078021
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 554205`
Commit: [`9429319718a55cef0e590d6c76ce0f69ac059a07`](https://github.com/NixOS/nixpkgs/commit/9429319718a55cef0e590d6c76ce0f69ac059a07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9429319718a55cef0e590d6c76ce0f69ac059a07..pull/554205/head))
Merge: [`dfdc1cc9430b8b84337903f2bd65cf1c862d12e9`](https://github.com/NixOS/nixpkgs/commit/dfdc1cc9430b8b84337903f2bd65cf1c862d12e9)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/32227458902/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/dwg3mlaq70gd2lgw0hvd4701zwdb0k3q-fresh-0.4.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/daii7lp345kgdvivxjgjn5mzlx0qka8w-fresh-0.4.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/nnn0594wynyr22vzfyvpw5cam7hx9i5c-fresh-0.4.9
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fresh-editor

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fresh-editor

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- fresh-editor
