From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink1-tool: 2.5.0 -> 2.7.0
Date: Fri, 20 Nov 2026 21:53:50 +0000
Message-ID: <590665.c7051523512@nixpkgs.nixlore.dev>
In-Reply-To: <590665@nixpkgs.nixlore.dev>
References: <590665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590665#issuecomment-7051523512
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120215350.sWtZOi3UJ-PMnu6QVEkE737LdjBWu6UowLVw_swV1e4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590665`
Commit: [`876655510eb64ee6da415e47d270dd12538da6d9`](https://github.com/NixOS/nixpkgs/commit/876655510eb64ee6da415e47d270dd12538da6d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/876655510eb64ee6da415e47d270dd12538da6d9..pull/590665/head))
Merge: [`fe5da714bb4d843913a6aeffe7a4dce51ef34559`](https://github.com/NixOS/nixpkgs/commit/fe5da714bb4d843913a6aeffe7a4dce51ef34559)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44823566293/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l7l5hkccwlwc7zdhqiwvrbf4543aaxfp-blink1-2.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9k6j0xiahlhnrbxqxxiz9irl0a3v1yv1-blink1-2.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/22sif7gvlri2cc9zicszj6q0m4hhy0my-blink1-2.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- blink1-tool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- blink1-tool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- blink1-tool
