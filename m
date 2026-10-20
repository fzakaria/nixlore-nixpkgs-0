From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onion-lang: init at 0.2.7
Date: Tue, 20 Oct 2026 17:46:40 +0000
Message-ID: <431664.c6297348617@nixpkgs.nixlore.dev>
In-Reply-To: <431664@nixpkgs.nixlore.dev>
References: <431664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431664#issuecomment-6297348617
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 431664`
Commit: [`1347a4fcffb0553dde3bef8bc10b10942a30216c`](https://github.com/NixOS/nixpkgs/commit/1347a4fcffb0553dde3bef8bc10b10942a30216c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1347a4fcffb0553dde3bef8bc10b10942a30216c..pull/431664/head))
Merge: [`ab726f0730f0b604cca39dcf4f059496d45eb264`](https://github.com/NixOS/nixpkgs/commit/ab726f0730f0b604cca39dcf4f059496d45eb264)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39466542636/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jr9qhk8j3vibxdrl72jpqmvng6yc875z-onion-lang-0.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r2p9hf0fk8nllk4brrw3cvhda6ln4srm-onion-lang-0.2.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01fdr1ndddyjnml876834qgb4v6mz4ql-onion-lang-0.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- onion-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- onion-lang

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- onion-lang
