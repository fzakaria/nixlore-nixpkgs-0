From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sca2d: 0.2.2 -> 0.4.0
Date: Tue, 29 Sep 2026 20:02:30 +0000
Message-ID: <568363.c5897698145@nixpkgs.nixlore.dev>
In-Reply-To: <568363@nixpkgs.nixlore.dev>
References: <568363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568363#issuecomment-5897698145
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568363`
Commit: [`f16b89be75e2a2d5785d839d07818b52ef19b88a`](https://github.com/NixOS/nixpkgs/commit/f16b89be75e2a2d5785d839d07818b52ef19b88a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f16b89be75e2a2d5785d839d07818b52ef19b88a..pull/568363/head))
Merge: [`5d10e820562dd19a937f0e6a1e5d62179204c9cb`](https://github.com/NixOS/nixpkgs/commit/5d10e820562dd19a937f0e6a1e5d62179204c9cb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/36622676119/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1rgzs343fha8m72sb6fkwvqpsri6zlhv-sca2d-0.4.0-dist \
  /nix/store/x57gz40n8gd19f1ksqx48r1dns8f7h5a-sca2d-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/31nfh6ilkxzclrp46yp0xxihpi5zkbmn-sca2d-0.4.0-dist \
  /nix/store/k7pv14k5vgj97m4ki9095rdfpqpq6pah-sca2d-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j8h48xgs2wzyxlz3b5hsfydm1s688jl8-sca2d-0.4.0-dist \
  /nix/store/jhyyw0vvi07w86kvm7l3rj1x6m5yl7xw-sca2d-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sca2d

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sca2d

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sca2d
