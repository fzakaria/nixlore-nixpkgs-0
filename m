From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reka: init at 0-unstable-2026-08-16
Date: Tue, 04 Aug 2026 07:22:24 +0000
Message-ID: <549046.c5175852571@nixpkgs.nixlore.dev>
In-Reply-To: <549046@nixpkgs.nixlore.dev>
References: <549046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549046#issuecomment-5175852571
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549046`
Commit: [`179b5db67068d04887ea9f979e1a96388e3f2a8c`](https://github.com/NixOS/nixpkgs/commit/179b5db67068d04887ea9f979e1a96388e3f2a8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/179b5db67068d04887ea9f979e1a96388e3f2a8c..pull/549046/head))
Merge: [`7227070fb61626540c3cbf0a1d9aaec33485fc19`](https://github.com/NixOS/nixpkgs/commit/7227070fb61626540c3cbf0a1d9aaec33485fc19)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/30887251364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a5bbvvxnw15vfka2a66lxnybfwlhqja1-reka-0-unstable-2026-04-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n85vwl474zfxy9v49fv4wvy11ayaw80n-reka-0-unstable-2026-04-19
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- reka

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- reka

---
### `aarch64-darwin` (sandbox = true)
:x: 1 package failed to build:

- reka
