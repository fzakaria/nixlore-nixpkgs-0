From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bngblaster: 0.9.39 -> 1.0.2
Date: Tue, 20 Oct 2026 05:48:25 +0000
Message-ID: <574608.c6284351543@nixpkgs.nixlore.dev>
In-Reply-To: <574608@nixpkgs.nixlore.dev>
References: <574608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574608#issuecomment-6284351543
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574608`
Commit: [`37d7a52589ce31b921387e7bc94de47e402471ce`](https://github.com/NixOS/nixpkgs/commit/37d7a52589ce31b921387e7bc94de47e402471ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37d7a52589ce31b921387e7bc94de47e402471ce..pull/574608/head))
Merge: [`7b22b227c7570a50ff4f2e400fdd4f62f10f6600`](https://github.com/NixOS/nixpkgs/commit/7b22b227c7570a50ff4f2e400fdd4f62f10f6600)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39376363285/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a0flkv6xiilsm5mybvq5n9k6wv6xqsnd-bngblaster-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6s64zhkdm9y9pv5av7dy16a3dl5mn00-bngblaster-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bngblaster

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bngblaster

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
