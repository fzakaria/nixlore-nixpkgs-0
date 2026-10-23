From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugs: 2.1.24 -> 2.1.27
Date: Fri, 23 Oct 2026 12:42:38 +0000
Message-ID: <551059.c6365133024@nixpkgs.nixlore.dev>
In-Reply-To: <551059@nixpkgs.nixlore.dev>
References: <551059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551059#issuecomment-6365133024
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551059`
Commit: [`c5a083a3624ed03c22ca30f1ec9e214a48e6c850`](https://github.com/NixOS/nixpkgs/commit/c5a083a3624ed03c22ca30f1ec9e214a48e6c850) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5a083a3624ed03c22ca30f1ec9e214a48e6c850..pull/551059/head))
Merge: [`8c1a7c77c3ad9824c39951f73a6188304630acc4`](https://github.com/NixOS/nixpkgs/commit/8c1a7c77c3ad9824c39951f73a6188304630acc4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39954909587/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v2b366fp7rj0fiml56lkm9m0067czvzn-ugs-2.1.27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g65dkmk43qzlazp1z19rd12lavlxlm9y-ugs-2.1.27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sjqiv3c0qlij8i7ddmrl4anjvljr0y3p-ugs-2.1.27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ugs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ugs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ugs
