From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chessh: init at 0.1.0
Date: Tue, 20 Oct 2026 01:38:40 +0000
Message-ID: <503218.c6281299967@nixpkgs.nixlore.dev>
In-Reply-To: <503218@nixpkgs.nixlore.dev>
References: <503218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503218#issuecomment-6281299967
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 503218`
Commit: [`cb8713fc7cac6fb33f5b17db0dd64a26c8d9e515`](https://github.com/NixOS/nixpkgs/commit/cb8713fc7cac6fb33f5b17db0dd64a26c8d9e515) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb8713fc7cac6fb33f5b17db0dd64a26c8d9e515..pull/503218/head))
Merge: [`c9c2ba28e747e6fa8321b5e4c5e91665d52deeca`](https://github.com/NixOS/nixpkgs/commit/c9c2ba28e747e6fa8321b5e4c5e91665d52deeca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39353907595/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nnynr0m4qi4hbzi060x42hb79dzgyk84-chessh-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1vyq4lpxvjnbxrdgp9flh3yy2g70rhw5-chessh-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s9245vcv3acilj2sbayvvywaz4scfgzw-chessh-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chessh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chessh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chessh
