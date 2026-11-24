From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silo: 2026-11-09T00-00-00Z -> 2026-11-12T00-00-00Z
Date: Tue, 24 Nov 2026 21:51:40 +0000
Message-ID: <592492.c7145484897@nixpkgs.nixlore.dev>
In-Reply-To: <592492@nixpkgs.nixlore.dev>
References: <592492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592492#issuecomment-7145484897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592492`
Commit: [`f937e547d4670e98137792022af89ac8b14bdb7f`](https://github.com/NixOS/nixpkgs/commit/f937e547d4670e98137792022af89ac8b14bdb7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f937e547d4670e98137792022af89ac8b14bdb7f..pull/592492/head))
Merge: [`6e5f53fc1cf4e9f15e031994a94b79789964be58`](https://github.com/NixOS/nixpkgs/commit/6e5f53fc1cf4e9f15e031994a94b79789964be58)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45492366839/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/66cvcqqap4kc4s1di1a80dylwvv7vg88-silo-2026-11-12T00-00-00Z
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i5v79d9shi0j9n2b8jxfdnr3fv3bpyv1-silo-2026-11-12T00-00-00Z
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ph6id0rvxgi2day5jhzj17qvz7r0nlj-silo-2026-11-12T00-00-00Z
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- silo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- silo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- silo
