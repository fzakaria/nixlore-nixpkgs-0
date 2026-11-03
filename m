From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar-client: 3.7.25 -> 3.7.29
Date: Tue, 03 Nov 2026 04:50:35 +0000
Message-ID: <582042.c6595742821@nixpkgs.nixlore.dev>
In-Reply-To: <582042@nixpkgs.nixlore.dev>
References: <582042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582042#issuecomment-6595742821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582042`
Commit: [`ea05c9e02c7736f9f303c0920909ec08f6f24c3f`](https://github.com/NixOS/nixpkgs/commit/ea05c9e02c7736f9f303c0920909ec08f6f24c3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea05c9e02c7736f9f303c0920909ec08f6f24c3f..pull/582042/head))
Merge: [`67ac78a44293f85a88013aebd52939d98d4feee3`](https://github.com/NixOS/nixpkgs/commit/67ac78a44293f85a88013aebd52939d98d4feee3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41580184376/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70zyphwrz1y63222qcr72a81a409kvl5-lunarclient-3.7.29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lunar-client

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
