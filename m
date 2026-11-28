From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo-cowsay: 2.0.4 -> 2.1.1
Date: Sat, 28 Nov 2026 12:23:09 +0000
Message-ID: <594527.c7239190527@nixpkgs.nixlore.dev>
In-Reply-To: <594527@nixpkgs.nixlore.dev>
References: <594527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594527#issuecomment-7239190527
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594527`
Commit: [`8d8556d3c9a0ae750ca6179e71aab8e613aeaecb`](https://github.com/NixOS/nixpkgs/commit/8d8556d3c9a0ae750ca6179e71aab8e613aeaecb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d8556d3c9a0ae750ca6179e71aab8e613aeaecb..pull/594527/head))
Merge: [`a2749cf0603f86133175e0af6e9dbeb98c72364a`](https://github.com/NixOS/nixpkgs/commit/a2749cf0603f86133175e0af6e9dbeb98c72364a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143741780/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cjjlzr952jnasv0r5nzcvj4c2xjx1rk2-neo-cowsay-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6blkiqghpb35g21awsd5rh34214xz0di-neo-cowsay-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ki705zyrbsmcb2nmbaki7l6cw6zm24fp-neo-cowsay-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- neo-cowsay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- neo-cowsay

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- neo-cowsay
