From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taze: 21.2.0 -> 21.3.0
Date: Thu, 22 Oct 2026 06:17:36 +0000
Message-ID: <572267.c6334167753@nixpkgs.nixlore.dev>
In-Reply-To: <572267@nixpkgs.nixlore.dev>
References: <572267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572267#issuecomment-6334167753
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572267`
Commit: [`fcd74cef9f973181771854cbe560ef053d95faa5`](https://github.com/NixOS/nixpkgs/commit/fcd74cef9f973181771854cbe560ef053d95faa5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcd74cef9f973181771854cbe560ef053d95faa5..pull/572267/head))
Merge: [`9643988ea0c86725344e81ef5fce837dc4893c0e`](https://github.com/NixOS/nixpkgs/commit/9643988ea0c86725344e81ef5fce837dc4893c0e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39473149752/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fy01fpbzax5a1zmk9ccvc778kz677w37-taze-21.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9h5kdri8ycx184sa3c596qi66abkc6yk-taze-21.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2ff0x21d1s1466hqrwkk12360hh40s5i-taze-21.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- taze

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- taze

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- taze
