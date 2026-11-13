From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svelte-check: 4.7.7 -> 4.7.8
Date: Fri, 13 Nov 2026 07:55:10 +0000
Message-ID: <587382.c6847380283@nixpkgs.nixlore.dev>
In-Reply-To: <587382@nixpkgs.nixlore.dev>
References: <587382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587382#issuecomment-6847380283
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587382`
Commit: [`af00f4bc081d774c166245433e517f6ec3490fd4`](https://github.com/NixOS/nixpkgs/commit/af00f4bc081d774c166245433e517f6ec3490fd4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af00f4bc081d774c166245433e517f6ec3490fd4..pull/587382/head))
Merge: [`4f139c299e2a15aac785668ffc2de1c3269fc772`](https://github.com/NixOS/nixpkgs/commit/4f139c299e2a15aac785668ffc2de1c3269fc772)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43388189857/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nnkxghig15l2my6vpx63731vn83qac6q-svelte-check-4.7.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6cds8hlagb10vly5hcndv86lc4jx4x2g-svelte-check-4.7.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgg62dw9qinrjgrmd38aqb08lifr5ibb-svelte-check-4.7.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- svelte-check

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- svelte-check

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- svelte-check
