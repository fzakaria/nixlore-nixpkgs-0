From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numen: 0.6.1 -> 0.7.0
Date: Wed, 21 Oct 2026 03:05:04 +0000
Message-ID: <571686.c6306997181@nixpkgs.nixlore.dev>
In-Reply-To: <571686@nixpkgs.nixlore.dev>
References: <571686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571686#issuecomment-6306997181
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571686`
Commit: [`fcd33346b2a3f84c66909164f46cebd15310abdf`](https://github.com/NixOS/nixpkgs/commit/fcd33346b2a3f84c66909164f46cebd15310abdf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcd33346b2a3f84c66909164f46cebd15310abdf..pull/571686/head))
Merge: [`dde47720279e6cff43c265e1d1a10c5aab600901`](https://github.com/NixOS/nixpkgs/commit/dde47720279e6cff43c265e1d1a10c5aab600901)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39524548852/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j8yk0887gfalcknlsigdfz060ccvdg9d-numen-0.7.0 \
  /nix/store/cl7nsydjj8qm2qw5q87m3a74asbyli46-vicinae-0.29.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/914gjqj70vibh89bv3lwhq506r58bvsg-numen-0.7.0 \
  /nix/store/9cjy33af7yrhr1an0armw0480igqlfi9-vicinae-0.29.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vaz6x3sjbbv4rqj6c3wnqdjnqajnczz7-vicinae-0.29.1 \
  /nix/store/v6gsk51rh13rrpbzx8cj6kx7v2vkj101-numen-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- numen
- vicinae

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- numen
- vicinae

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- numen
- vicinae
