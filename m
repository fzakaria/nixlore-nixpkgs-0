From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confy: 0.9.0 -> 0.9.2
Date: Tue, 03 Nov 2026 14:30:36 +0000
Message-ID: <554296.c6606488347@nixpkgs.nixlore.dev>
In-Reply-To: <554296@nixpkgs.nixlore.dev>
References: <554296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554296#issuecomment-6606488347
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 554296`
Commit: [`80a751a32a04755b2530906e3119e3e2b1601679`](https://github.com/NixOS/nixpkgs/commit/80a751a32a04755b2530906e3119e3e2b1601679) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80a751a32a04755b2530906e3119e3e2b1601679..pull/554296/head))
Merge: [`179d3a6726192e4363b3b7300b9328c364993d8b`](https://github.com/NixOS/nixpkgs/commit/179d3a6726192e4363b3b7300b9328c364993d8b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41653025089/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rysb6bkizf39ak1fn1px3hjwsvc03cg-confy-0.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/whz2lv4bwzr3lx8f8b5v02x5gljfwm2y-confy-0.9.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jvb305r46wzp4gcam307rc6nvhnnzwl4-confy-0.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- confy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- confy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- confy
