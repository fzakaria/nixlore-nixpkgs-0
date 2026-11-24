From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaugePlugins.java: 0.12.0 -> 1.0.5
Date: Tue, 24 Nov 2026 07:13:31 +0000
Message-ID: <592012.c7124755020@nixpkgs.nixlore.dev>
In-Reply-To: <592012@nixpkgs.nixlore.dev>
References: <592012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592012#issuecomment-7124755020
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592012`
Commit: [`054bbd298f1503f2212902fff9e58a0e2b9364d0`](https://github.com/NixOS/nixpkgs/commit/054bbd298f1503f2212902fff9e58a0e2b9364d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/054bbd298f1503f2212902fff9e58a0e2b9364d0..pull/592012/head))
Merge: [`40e43df056328f898351603860beb732ff3c0ebb`](https://github.com/NixOS/nixpkgs/commit/40e43df056328f898351603860beb732ff3c0ebb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45345095522/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32phr234vyh6bdf2xmh1p611i8bygc4s-gauge-plugin-java-1.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1kjwsbb06hfy1vrgksygskfdn1vcyql6-gauge-plugin-java-1.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g4hhzpvw86gr1qkqm1f6fj4cbmdznysf-gauge-plugin-java-1.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.java

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.java

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gaugePlugins.java
