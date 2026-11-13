From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doggo: 1.4.0 -> 1.4.2
Date: Fri, 13 Nov 2026 07:48:12 +0000
Message-ID: <587393.c6847259082@nixpkgs.nixlore.dev>
In-Reply-To: <587393@nixpkgs.nixlore.dev>
References: <587393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587393#issuecomment-6847259082
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587393`
Commit: [`ac1b3d5e75ca619a12a8024e0ae16e5896588895`](https://github.com/NixOS/nixpkgs/commit/ac1b3d5e75ca619a12a8024e0ae16e5896588895) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac1b3d5e75ca619a12a8024e0ae16e5896588895..pull/587393/head))
Merge: [`f5bf039bf9f8cd9f97a4d9ea72cd9672c62c92fd`](https://github.com/NixOS/nixpkgs/commit/f5bf039bf9f8cd9f97a4d9ea72cd9672c62c92fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43387546832/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rh0q0nhgh9dwh011fgnfr9jns02xika3-doggo-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zj6zxzffhzbs46fxsxpqki0xnn6l5aa7-doggo-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- doggo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- doggo

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- doggo
