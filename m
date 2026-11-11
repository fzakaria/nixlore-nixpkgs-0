From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] september: 0.5.4 -> 0.5.5
Date: Wed, 11 Nov 2026 10:31:27 +0000
Message-ID: <586614.c6793457051@nixpkgs.nixlore.dev>
In-Reply-To: <586614@nixpkgs.nixlore.dev>
References: <586614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586614#issuecomment-6793457051
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586614`
Commit: [`b52e4d5472cb44ced36e3be8ed6c9ed5e36b5d0a`](https://github.com/NixOS/nixpkgs/commit/b52e4d5472cb44ced36e3be8ed6c9ed5e36b5d0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b52e4d5472cb44ced36e3be8ed6c9ed5e36b5d0a..pull/586614/head))
Merge: [`094fb252f2e8f66a50f98a59b64441b11d411d8f`](https://github.com/NixOS/nixpkgs/commit/094fb252f2e8f66a50f98a59b64441b11d411d8f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43002690940/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rfvznp8llbx4lpcg74hbdary3fsrd164-september-0.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1g93f4jm7k4mdxjqg04nj8dbp87n22hy-september-0.5.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m7xmg2f25ksgh3phcns4b0k3mvc6rf2h-september-0.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- september

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- september

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- september
