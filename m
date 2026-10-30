From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: 0.9.2 -> 0.9.3
Date: Fri, 30 Oct 2026 05:21:05 +0000
Message-ID: <580549.c6515635442@nixpkgs.nixlore.dev>
In-Reply-To: <580549@nixpkgs.nixlore.dev>
References: <580549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580549#issuecomment-6515635442
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580549`
Commit: [`751a52d5894018a4daa4370c5e3bbe615c80b7be`](https://github.com/NixOS/nixpkgs/commit/751a52d5894018a4daa4370c5e3bbe615c80b7be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/751a52d5894018a4daa4370c5e3bbe615c80b7be..pull/580549/head))
Merge: [`a78e9ed43e4d46a1ba1d20686bc94564297018c3`](https://github.com/NixOS/nixpkgs/commit/a78e9ed43e4d46a1ba1d20686bc94564297018c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007693986/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3gb8i52v5rcaahvhvrwckh1j5sm5sa8l-openlinkhub-0.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l3iknl39nk1cy6qjcn3bl64m48crazys-openlinkhub-0.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openlinkhub

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openlinkhub
