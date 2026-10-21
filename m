From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linum: init at 1.0.7
Date: Wed, 21 Oct 2026 00:12:47 +0000
Message-ID: <501867.c6304716768@nixpkgs.nixlore.dev>
In-Reply-To: <501867@nixpkgs.nixlore.dev>
References: <501867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501867#issuecomment-6304716768
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 501867`
Commit: [`f73bf66de96acef2cd450cea5e579caa881244fd`](https://github.com/NixOS/nixpkgs/commit/f73bf66de96acef2cd450cea5e579caa881244fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f73bf66de96acef2cd450cea5e579caa881244fd..pull/501867/head))
Merge: [`c7bae464e6386e66d5c19288ce22bc6e3fa661ba`](https://github.com/NixOS/nixpkgs/commit/c7bae464e6386e66d5c19288ce22bc6e3fa661ba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39519375153/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9hn8w16yrrf101kqck7addq82jwcz2fv-linum-1.0.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0r5ayh67nyylg14in91qv1nb1acyyg6-linum-1.0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2pvsikd38k4b9b8f610q9a06hgpla18q-linum-1.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- linum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- linum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- linum
