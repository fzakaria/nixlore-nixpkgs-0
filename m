From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] art: 1.26.9 -> 1.26.11
Date: Tue, 20 Oct 2026 05:49:23 +0000
Message-ID: <574613.c6284363039@nixpkgs.nixlore.dev>
In-Reply-To: <574613@nixpkgs.nixlore.dev>
References: <574613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574613#issuecomment-6284363039
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574613`
Commit: [`dfc26d591f037ee9dc6ae4d576afb529de6bde87`](https://github.com/NixOS/nixpkgs/commit/dfc26d591f037ee9dc6ae4d576afb529de6bde87) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfc26d591f037ee9dc6ae4d576afb529de6bde87..pull/574613/head))
Merge: [`ba07bb0a7ce7f2fca6907cc664fcd00611d5d09a`](https://github.com/NixOS/nixpkgs/commit/ba07bb0a7ce7f2fca6907cc664fcd00611d5d09a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39376185653/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8kvawdfvqwkr23m6njfy8mcb338zkxs4-art-1.26.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- art

---
### `aarch64-linux`

  :x: 1 package failed to build:

- art

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
