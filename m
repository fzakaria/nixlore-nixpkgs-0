From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: 0.15.3 -> 0.16.1
Date: Fri, 20 Nov 2026 22:41:12 +0000
Message-ID: <590500.c7052378765@nixpkgs.nixlore.dev>
In-Reply-To: <590500@nixpkgs.nixlore.dev>
References: <590500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590500#issuecomment-7052378765
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590500`
Commit: [`fbf2e03eba53eead771d8f6eecc70508654cfeaf`](https://github.com/NixOS/nixpkgs/commit/fbf2e03eba53eead771d8f6eecc70508654cfeaf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fbf2e03eba53eead771d8f6eecc70508654cfeaf..pull/590500/head))
Merge: [`a2596578ec3ea845efc67f0602647ab7c741e43c`](https://github.com/NixOS/nixpkgs/commit/a2596578ec3ea845efc67f0602647ab7c741e43c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44829224236/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p968sfks4ywczjxzl4qw6nbfbdg4vbcb-routinator-0.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c768q0fyfyi7njkr23r0ih71kyyr34vk-routinator-0.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6h9bbp4w5z8hccdvbm2jy0mfyy91g3k7-routinator-0.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- routinator

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- routinator

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- routinator
