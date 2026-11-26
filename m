From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zaparoo: 2.23.0 -> 2.23.1
Date: Thu, 26 Nov 2026 03:31:13 +0000
Message-ID: <592939.c7181790244@nixpkgs.nixlore.dev>
In-Reply-To: <592939@nixpkgs.nixlore.dev>
References: <592939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592939#issuecomment-7181790244
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592939`
Commit: [`3ca0afd45e2d1506249c81a9484a7ecd343de61b`](https://github.com/NixOS/nixpkgs/commit/3ca0afd45e2d1506249c81a9484a7ecd343de61b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ca0afd45e2d1506249c81a9484a7ecd343de61b..pull/592939/head))
Merge: [`dea29d1fa01c2dfa17a8cffe08783d05332d13ef`](https://github.com/NixOS/nixpkgs/commit/dea29d1fa01c2dfa17a8cffe08783d05332d13ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45748052339/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/45ihhzyjjb0ng8zdny1rkjqhx9c8kbf1-zaparoo-2.23.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zwsk8nizy21n7r1nhdy0x88n9bhbkj08-zaparoo-2.23.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/35ff647x3693f5j01cf13bxpkw0qq3dw-zaparoo-2.23.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zaparoo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zaparoo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zaparoo
