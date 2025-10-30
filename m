From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy-copy: init at 1.6.1
Date: Thu, 30 Oct 2025 04:51:28 +0000
Message-ID: <456824.c3466123075@nixpkgs.nixlore.dev>
In-Reply-To: <456824@nixpkgs.nixlore.dev>
References: <456824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456824#issuecomment-3466123075
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456824`
Commit: [`8a0acd234dd1cee2cd712c3bd5a9de0ecb760545`](https://github.com/NixOS/nixpkgs/commit/8a0acd234dd1cee2cd712c3bd5a9de0ecb760545) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a0acd234dd1cee2cd712c3bd5a9de0ecb760545..pull/456824/head))
Merge: [`eca0635734642449338cc3538c023ae8460bc672`](https://github.com/NixOS/nixpkgs/commit/eca0635734642449338cc3538c023ae8460bc672)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18930114524

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456824-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q0x6zc6kmmjfb6asdag7qmf4hmzxynbv-clippy-copy-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456824-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xk4q4hpdzv2plb24s2m392pg7qnr71rj-clippy-copy-1.6.1
```
---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clippy-copy

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clippy-copy
