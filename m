From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: 2.36.6 -> 2.36.7
Date: Thu, 22 Oct 2026 05:24:08 +0000
Message-ID: <573321.c6333427060@nixpkgs.nixlore.dev>
In-Reply-To: <573321@nixpkgs.nixlore.dev>
References: <573321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573321#issuecomment-6333427060
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573321`
Commit: [`71c5bbad743c1fc2e9bcc0e35830c2dda78195a9`](https://github.com/NixOS/nixpkgs/commit/71c5bbad743c1fc2e9bcc0e35830c2dda78195a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71c5bbad743c1fc2e9bcc0e35830c2dda78195a9..pull/573321/head))
Merge: [`8c65b8839a9a2768920e988dce774e389600b126`](https://github.com/NixOS/nixpkgs/commit/8c65b8839a9a2768920e988dce774e389600b126)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39433631009/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52amm0splxpxchpkcrkglldyxal4lsxd-coder-2.36.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k467fg8jhlji8mipngs94n3cmjxrwx29-coder-2.36.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5x83rhf4rx0bp20vc0z212gwrixsl63r-coder-2.36.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- coder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- coder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- coder
