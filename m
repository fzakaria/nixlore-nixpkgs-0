From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird-dashboard: 2.94.0 -> 2.98.0
Date: Fri, 23 Oct 2026 02:09:28 +0000
Message-ID: <559696.c6355694023@nixpkgs.nixlore.dev>
In-Reply-To: <559696@nixpkgs.nixlore.dev>
References: <559696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559696#issuecomment-6355694023
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559696`
Commit: [`c9f130a3798c115b6f30c16b8c9a52527059cc61`](https://github.com/NixOS/nixpkgs/commit/c9f130a3798c115b6f30c16b8c9a52527059cc61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9f130a3798c115b6f30c16b8c9a52527059cc61..pull/559696/head))
Merge: [`971f77122b32dd17ab7d96b5c48f07a425fa3b6b`](https://github.com/NixOS/nixpkgs/commit/971f77122b32dd17ab7d96b5c48f07a425fa3b6b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39887081436/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gln1j862fcpxmnwm18lz57zr9dnq4d2i-netbird-dashboard-2.95.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0d5p6xlqzj7rirnw829l5b3di38n9qdd-netbird-dashboard-2.95.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netbird-dashboard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netbird-dashboard

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- netbird-dashboard
