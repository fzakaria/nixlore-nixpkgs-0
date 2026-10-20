From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json_schema_validator: 2.4.0 -> 2.4.1
Date: Tue, 20 Oct 2026 10:50:55 +0000
Message-ID: <573871.c6289213798@nixpkgs.nixlore.dev>
In-Reply-To: <573871@nixpkgs.nixlore.dev>
References: <573871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573871#issuecomment-6289213798
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573871`
Commit: [`77493c86afedcef7d9654a5dd481088a73ab23b5`](https://github.com/NixOS/nixpkgs/commit/77493c86afedcef7d9654a5dd481088a73ab23b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77493c86afedcef7d9654a5dd481088a73ab23b5..pull/573871/head))
Merge: [`d360d533e9a256d37700f8306217ed42df614d9e`](https://github.com/NixOS/nixpkgs/commit/d360d533e9a256d37700f8306217ed42df614d9e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39408082119/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/86154d67hz1j7himfg7yrdvbmgklzh9b-nlohmann_json_schema_validator-2.4.1-dev \
  /nix/store/skdg4hq94pxvphmsp88ljz611n9mhaqm-mnxdom-3.0 \
  /nix/store/3lisqr257f0drhqfaqhp3qi8zhn9fd0w-mnxdom-3.0-dev \
  /nix/store/pnajayjrca5nzi9gvhpzqaycfh8ifv8b-nlohmann_json_schema_validator-2.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3hwgkyzwzq5kdb2sa9kh02mcdnwkg5pv-nlohmann_json_schema_validator-2.4.1 \
  /nix/store/4q4y9fbmrghna6n6mb4w2ds7hhpidkgh-mnxdom-3.0-dev \
  /nix/store/yh65qqwd40c3sxlfqkhlxrw6c5wg5551-nlohmann_json_schema_validator-2.4.1-dev \
  /nix/store/9gb4fx4cigqyhz6psjhphz754i37r358-mnxdom-3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5qf7d4yf0qwi256xra5k6r3pq5bvkljn-mnxdom-3.0-dev \
  /nix/store/gd4p378x0fmd5fsnhmvg84q0xdmkmmv6-nlohmann_json_schema_validator-2.4.1-dev \
  /nix/store/4nkwj6fs4s4g0wiq5d2hm7i390r3jc0k-mnxdom-3.0 \
  /nix/store/2n18xv6ndhwbh6fz56qzrl8i8ysajkws-nlohmann_json_schema_validator-2.4.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- musescore

  :white_check_mark: 2 packages built:

- nlohmann_json_schema_validator
- mnxdom

---
### `aarch64-linux`

  :x: 1 package failed to build:

- musescore

  :white_check_mark: 2 packages built:

- nlohmann_json_schema_validator
- mnxdom

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- musescore

  :white_check_mark: 2 packages built:

- mnxdom
- nlohmann_json_schema_validator
