From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimi-code: init at 2.4.0
Date: Mon, 19 Oct 2026 22:43:15 +0000
Message-ID: <556629.c6278981714@nixpkgs.nixlore.dev>
In-Reply-To: <556629@nixpkgs.nixlore.dev>
References: <556629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556629#issuecomment-6278981714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 556629`
Commit: [`ec1125fde0df765a7207c36b65357db61937f263`](https://github.com/NixOS/nixpkgs/commit/ec1125fde0df765a7207c36b65357db61937f263) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec1125fde0df765a7207c36b65357db61937f263..pull/556629/head))
Merge: [`07d9cd5d3e417e164a507f106f0185acb26dbdd5`](https://github.com/NixOS/nixpkgs/commit/07d9cd5d3e417e164a507f106f0185acb26dbdd5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39335015438/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sbks7cd2fjlf0hqm40d4vqzsq7hjrb45-kimi-code-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g2zz0iy8sx4rkhvfjlj6d28h8adii7jp-kimi-code-2.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vchzjilv1pzr4r9ayj3dm99vdyxhzxrb-kimi-code-2.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kimi-code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kimi-code

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kimi-code
