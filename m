From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syntaqlite: 0.12.1 -> 0.13.0
Date: Tue, 20 Oct 2026 04:45:09 +0000
Message-ID: <574924.c6283584829@nixpkgs.nixlore.dev>
In-Reply-To: <574924@nixpkgs.nixlore.dev>
References: <574924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574924#issuecomment-6283584829
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574924`
Commit: [`c2308d42abf65eeef104648c5044721549c32ead`](https://github.com/NixOS/nixpkgs/commit/c2308d42abf65eeef104648c5044721549c32ead) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2308d42abf65eeef104648c5044721549c32ead..pull/574924/head))
Merge: [`9eb518426c38e5171694930f69a23e5342f99b42`](https://github.com/NixOS/nixpkgs/commit/9eb518426c38e5171694930f69a23e5342f99b42)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39368735552/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3hcabp5drmchsh5zs73679j9s038gf98-syntaqlite-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zg8pw9xwdjb3rmxz44rhf6hcpm0k55ci-syntaqlite-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ci0f1665fvh7yvi7brzc275mxndaihdl-syntaqlite-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- syntaqlite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- syntaqlite

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- syntaqlite
