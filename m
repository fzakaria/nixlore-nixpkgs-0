From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshm: 1.11.0 -> 1.12.0
Date: Wed, 11 Nov 2026 13:56:23 +0000
Message-ID: <585163.c6797752145@nixpkgs.nixlore.dev>
In-Reply-To: <585163@nixpkgs.nixlore.dev>
References: <585163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585163#issuecomment-6797752145
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585163`
Commit: [`899e77ad0958d3f2e02d22c5829eaa8c6ca8bdbb`](https://github.com/NixOS/nixpkgs/commit/899e77ad0958d3f2e02d22c5829eaa8c6ca8bdbb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/899e77ad0958d3f2e02d22c5829eaa8c6ca8bdbb..pull/585163/head))
Merge: [`444233679c5d42fccfeda1e5e7d80141fc4a4ab5`](https://github.com/NixOS/nixpkgs/commit/444233679c5d42fccfeda1e5e7d80141fc4a4ab5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43029791546/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yd62s5qzikr4v5gzkqqb94lhf230cs7v-sshm-1.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/il6bz73zjgfbpqlfmy2g08mp5cyjjzvp-sshm-1.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pcjrp0vxqwyn1myfjrfwz71fakh6hxcm-sshm-1.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sshm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sshm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sshm
