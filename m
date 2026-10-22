From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.17.0.0 -> 2.17.0.2
Date: Thu, 22 Oct 2026 10:08:06 +0000
Message-ID: <568242.c6338176007@nixpkgs.nixlore.dev>
In-Reply-To: <568242@nixpkgs.nixlore.dev>
References: <568242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568242#issuecomment-6338176007
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568242`
Commit: [`03e53d86028a9016d130f2831c127ce594cf5cd6`](https://github.com/NixOS/nixpkgs/commit/03e53d86028a9016d130f2831c127ce594cf5cd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03e53d86028a9016d130f2831c127ce594cf5cd6..pull/568242/head))
Merge: [`e84c5e58c3c4ecfda7e2370524d5db38007ce3a5`](https://github.com/NixOS/nixpkgs/commit/e84c5e58c3c4ecfda7e2370524d5db38007ce3a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39667183936/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yir3pq4sbbj34613rgr57gqkyr1d20lw-calc-2.17.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8zp9p96l266m7k3h4sywl6vadbhz31k6-calc-2.17.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/792qqpi1016lkc7fj2ip9gancksapkld-calc-2.17.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- calc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- calc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- calc
