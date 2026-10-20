From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawarich: 1.15.3 -> 1.16.0
Date: Tue, 20 Oct 2026 00:44:29 +0000
Message-ID: <575231.c6280622173@nixpkgs.nixlore.dev>
In-Reply-To: <575231@nixpkgs.nixlore.dev>
References: <575231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575231#issuecomment-6280622173
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575231`
Commit: [`3886545d8b8f1d4b3163b9e5a5877beb9087b20f`](https://github.com/NixOS/nixpkgs/commit/3886545d8b8f1d4b3163b9e5a5877beb9087b20f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3886545d8b8f1d4b3163b9e5a5877beb9087b20f..pull/575231/head))
Merge: [`7b65aa9c5105eecb92fd0e721c7e5fa135e6cfde`](https://github.com/NixOS/nixpkgs/commit/7b65aa9c5105eecb92fd0e721c7e5fa135e6cfde)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39348715145/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3yz51fz7cch51fkc6pm08ixx3np920w2-dawarich-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cqdw23syvdmhvjl0hpf9s20mbn4snd8v-dawarich-1.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dawarich

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dawarich

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
