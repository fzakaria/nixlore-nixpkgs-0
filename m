From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slibGuile: 3c2 -> 3c3
Date: Thu, 22 Oct 2026 04:17:42 +0000
Message-ID: <566054.c6332572412@nixpkgs.nixlore.dev>
In-Reply-To: <566054@nixpkgs.nixlore.dev>
References: <566054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566054#issuecomment-6332572412
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566054`
Commit: [`30ea0931daaffd4f18d8c95ac22ca38eb995ea5b`](https://github.com/NixOS/nixpkgs/commit/30ea0931daaffd4f18d8c95ac22ca38eb995ea5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30ea0931daaffd4f18d8c95ac22ca38eb995ea5b..pull/566054/head))
Merge: [`95fd0baaa2e95079e2f9b122a4ae73020f5e84cf`](https://github.com/NixOS/nixpkgs/commit/95fd0baaa2e95079e2f9b122a4ae73020f5e84cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39721037183/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hmab5gx17n9slxlbdmrc7p21qal5jrqs-slib-3c3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mc8jan0i7h7k50m36vna3zfj2xm6k04m-slib-3c3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r1vsvda24ix486iqwg9pw4zd7258r1gi-slib-3c3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slibGuile

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- slibGuile

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slibGuile
