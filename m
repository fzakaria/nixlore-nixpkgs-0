From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimfw: 1.20.0 -> 1.20.2
Date: Sat, 31 Oct 2026 06:25:44 +0000
Message-ID: <553479.c6540064151@nixpkgs.nixlore.dev>
In-Reply-To: <553479@nixpkgs.nixlore.dev>
References: <553479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553479#issuecomment-6540064151
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 553479`
Commit: [`20afb12ff3921a1fc9f0e4218e1bbd1e466a0a33`](https://github.com/NixOS/nixpkgs/commit/20afb12ff3921a1fc9f0e4218e1bbd1e466a0a33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20afb12ff3921a1fc9f0e4218e1bbd1e466a0a33..pull/553479/head))
Merge: [`8e17d93d5a6cff642b27501a68a253c3bf2ed8f5`](https://github.com/NixOS/nixpkgs/commit/8e17d93d5a6cff642b27501a68a253c3bf2ed8f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41175505735/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gdiifgkaykn071ll6fx7s4phjk6zzcfa-zimfw-1.20.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j7ji2143w1wdzd3s65sm9gs8cfhvkw0f-zimfw-1.20.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r1vv52j8mbdylg8xsf22lsna0ivv29lr-zimfw-1.20.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zimfw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zimfw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zimfw
