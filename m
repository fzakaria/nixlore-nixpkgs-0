From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cedar: 4.14.1 -> 4.15.0
Date: Fri, 27 Nov 2026 03:49:56 +0000
Message-ID: <593933.c7209306318@nixpkgs.nixlore.dev>
In-Reply-To: <593933@nixpkgs.nixlore.dev>
References: <593933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593933#issuecomment-7209306318
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593933`
Commit: [`341a4e8fc89bddc6cf6f4b82f147624b43c6d9e5`](https://github.com/NixOS/nixpkgs/commit/341a4e8fc89bddc6cf6f4b82f147624b43c6d9e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/341a4e8fc89bddc6cf6f4b82f147624b43c6d9e5..pull/593933/head))
Merge: [`07e6c9edddc8a17f9941b3292b7343339eefcaf2`](https://github.com/NixOS/nixpkgs/commit/07e6c9edddc8a17f9941b3292b7343339eefcaf2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935501751/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4hx8k9nfx5in8whmjw456y5a68p6q77v-cedar-4.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5y385msmsfblvsdl1374s63iyc6i0gbg-cedar-4.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k2glkswqgzrbmbyq86ajjdx23v7qh71j-cedar-4.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cedar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cedar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cedar
