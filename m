From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neil: 0.3.70 -> 0.3.71
Date: Fri, 30 Oct 2026 08:41:45 +0000
Message-ID: <579685.c6518702391@nixpkgs.nixlore.dev>
In-Reply-To: <579685@nixpkgs.nixlore.dev>
References: <579685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579685#issuecomment-6518702391
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579685`
Commit: [`f5cca1d7f0066f1d5e6eb75cd0bdf457bef9d38a`](https://github.com/NixOS/nixpkgs/commit/f5cca1d7f0066f1d5e6eb75cd0bdf457bef9d38a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5cca1d7f0066f1d5e6eb75cd0bdf457bef9d38a..pull/579685/head))
Merge: [`aa7419ddedb24e3f04b00a1c86d68a970925d429`](https://github.com/NixOS/nixpkgs/commit/aa7419ddedb24e3f04b00a1c86d68a970925d429)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41027290678/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0058lxjk97kad648idagwc8ylgv5mdl2-neil-0.3.71
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7swwpl9g68l7nv3ijz7l3iac03r8rnp4-neil-0.3.71
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0sh2095bksbb1q4xx2gaaq5mwh4zx8wm-neil-0.3.71
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- neil

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- neil

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- neil
