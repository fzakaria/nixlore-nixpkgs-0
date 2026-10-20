From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo-lang: 2.20.0 -> 2.21.0
Date: Tue, 20 Oct 2026 17:26:29 +0000
Message-ID: <572318.c6296951361@nixpkgs.nixlore.dev>
In-Reply-To: <572318@nixpkgs.nixlore.dev>
References: <572318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572318#issuecomment-6296951361
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572318`
Commit: [`1d5378f8d0f9b60809fed728df28f61ad4ff38f1`](https://github.com/NixOS/nixpkgs/commit/1d5378f8d0f9b60809fed728df28f61ad4ff38f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d5378f8d0f9b60809fed728df28f61ad4ff38f1..pull/572318/head))
Merge: [`ecf798a7fcbd6a4703e0d2e8b2849b06562fc385`](https://github.com/NixOS/nixpkgs/commit/ecf798a7fcbd6a4703e0d2e8b2849b06562fc385)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39462704487/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/80xca3hq9j956fwji5ikbl95aps7lcmx-cairo-2.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r8cqy1sgsx8r7q9m25lzw81m95mjnd0v-cairo-2.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hj3dimq07gb0q6r2jn8sxl1q8c0a4pa2-cairo-2.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cairo-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cairo-lang

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cairo-lang
