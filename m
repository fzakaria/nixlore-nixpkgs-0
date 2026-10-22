From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interactsh: 1.3.1 -> 1.4.1
Date: Thu, 22 Oct 2026 02:14:56 +0000
Message-ID: <566526.c6331053633@nixpkgs.nixlore.dev>
In-Reply-To: <566526@nixpkgs.nixlore.dev>
References: <566526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566526#issuecomment-6331053633
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566526`
Commit: [`0a00befb0761a94d272613fe0118de737c145b58`](https://github.com/NixOS/nixpkgs/commit/0a00befb0761a94d272613fe0118de737c145b58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a00befb0761a94d272613fe0118de737c145b58..pull/566526/head))
Merge: [`ed56e4d24dafaad133e4a99da9ea2842bb12c90f`](https://github.com/NixOS/nixpkgs/commit/ed56e4d24dafaad133e4a99da9ea2842bb12c90f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39709920224/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pi03chj3nwcr91h9r13aal2vdc4r1p9a-interactsh-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y288cif1hy3z42raq8hgdz7w1ynm5mf2-interactsh-1.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8n68df02wch51mbv845kc25cfdyrahn0-interactsh-1.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- interactsh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- interactsh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- interactsh
