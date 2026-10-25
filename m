From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml-language-server: 1.25.0 -> 2.0.0
Date: Sun, 25 Oct 2026 10:58:51 +0000
Message-ID: <577278.c6396784586@nixpkgs.nixlore.dev>
In-Reply-To: <577278@nixpkgs.nixlore.dev>
References: <577278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577278#issuecomment-6396784586
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577278`
Commit: [`312a807ebf37969d2b53c3201c181f37f7408908`](https://github.com/NixOS/nixpkgs/commit/312a807ebf37969d2b53c3201c181f37f7408908) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/312a807ebf37969d2b53c3201c181f37f7408908..pull/577278/head))
Merge: [`4a2d38727748311c4550df997a46a19335c7cbf7`](https://github.com/NixOS/nixpkgs/commit/4a2d38727748311c4550df997a46a19335c7cbf7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40185666249/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cg0b9ybipf12833mas8wcjklxq6qf4g0-yaml-language-server-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l742439q2vc47qwczxsgg7s7rm3fcr5x-yaml-language-server-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qqfzgz76d7w6crv6riz8nyzj2fg20shi-yaml-language-server-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaml-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaml-language-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yaml-language-server
