From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neonmodem: 1.1.0 -> 2.1.0
Date: Thu, 22 Oct 2026 05:38:29 +0000
Message-ID: <572880.c6333620826@nixpkgs.nixlore.dev>
In-Reply-To: <572880@nixpkgs.nixlore.dev>
References: <572880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572880#issuecomment-6333620826
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572880`
Commit: [`6d05d3ed54374c4464d499ec3f32256a4b757018`](https://github.com/NixOS/nixpkgs/commit/6d05d3ed54374c4464d499ec3f32256a4b757018) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d05d3ed54374c4464d499ec3f32256a4b757018..pull/572880/head))
Merge: [`3aa1d1ae87ac4378a2ac4e7e1d8b1d58e066ad9b`](https://github.com/NixOS/nixpkgs/commit/3aa1d1ae87ac4378a2ac4e7e1d8b1d58e066ad9b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39446822443/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6n9wgq1zpaz343a88a8fg1mrr8b7ywnb-neonmodem-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d2zz3h57syrdvgxqqjrciqmgqlg9rwrl-neonmodem-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- neonmodem

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- neonmodem

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- neonmodem
