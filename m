From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-cmd: 1.0.1 -> 1.0.3
Date: Wed, 11 Nov 2026 10:23:06 +0000
Message-ID: <586656.c6793292821@nixpkgs.nixlore.dev>
In-Reply-To: <586656@nixpkgs.nixlore.dev>
References: <586656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586656#issuecomment-6793292821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586656`
Commit: [`891310d18a40c78af156600ce4d6b71276cd67f3`](https://github.com/NixOS/nixpkgs/commit/891310d18a40c78af156600ce4d6b71276cd67f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/891310d18a40c78af156600ce4d6b71276cd67f3..pull/586656/head))
Merge: [`d4904fc43210b4d4d9af965ce81d3d151d66e164`](https://github.com/NixOS/nixpkgs/commit/d4904fc43210b4d4d9af965ce81d3d151d66e164)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43002019574/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90yd2ps1zk8gg8vhclmsmy7m4z3lhjr0-obs-cmd-1.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n86hyqv23lavyd8sqn9hyhwpzvrwsibs-obs-cmd-1.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14ysa5d27ywf4lvarxbh06cmr6fgc4dh-obs-cmd-1.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- obs-cmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- obs-cmd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- obs-cmd
