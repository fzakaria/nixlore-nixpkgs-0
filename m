From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 4.0.6 -> 4.1.0
Date: Tue, 03 Nov 2026 05:27:58 +0000
Message-ID: <581279.c6596219054@nixpkgs.nixlore.dev>
In-Reply-To: <581279@nixpkgs.nixlore.dev>
References: <581279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581279#issuecomment-6596219054
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581279`
Commit: [`68e869c6ee91d583c07d2278a3ece91a74e65b82`](https://github.com/NixOS/nixpkgs/commit/68e869c6ee91d583c07d2278a3ece91a74e65b82) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68e869c6ee91d583c07d2278a3ece91a74e65b82..pull/581279/head))
Merge: [`e38a5e1673fd273987fcf163d366012b3cdf67ce`](https://github.com/NixOS/nixpkgs/commit/e38a5e1673fd273987fcf163d366012b3cdf67ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41583869055/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q0c235an5k02bzmbyr8m8yyxja34sw27-morgen-4.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- morgen

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
