From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdevelop: 5.6.283 -> 5.6.284
Date: Tue, 20 Oct 2026 05:13:54 +0000
Message-ID: <574814.c6283926074@nixpkgs.nixlore.dev>
In-Reply-To: <574814@nixpkgs.nixlore.dev>
References: <574814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574814#issuecomment-6283926074
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574814`
Commit: [`d6df463c979ba76ffbfdeba4ff828aade50a200d`](https://github.com/NixOS/nixpkgs/commit/d6df463c979ba76ffbfdeba4ff828aade50a200d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6df463c979ba76ffbfdeba4ff828aade50a200d..pull/574814/head))
Merge: [`7956c47cde270537a0c08d02c02a528d3d779de0`](https://github.com/NixOS/nixpkgs/commit/7956c47cde270537a0c08d02c02a528d3d779de0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39372397873/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0ywb3fcb64hhknwzjx6yxz55akvkdys-gdevelop-5.6.284
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mayg1djg0b8cp69gmsampmlppc8nyw79-gdevelop-5.6.284
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gdevelop

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gdevelop
