From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.opera: 0-unstable-2026-08-21 -> 0-unstable-2026-10-12
Date: Thu, 22 Oct 2026 01:14:33 +0000
Message-ID: <572482.c6330272001@nixpkgs.nixlore.dev>
In-Reply-To: <572482@nixpkgs.nixlore.dev>
References: <572482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572482#issuecomment-6330272001
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 572482`
Commit: [`0fc32e636115e5231c1c31f991e03db9dc8678db`](https://github.com/NixOS/nixpkgs/commit/0fc32e636115e5231c1c31f991e03db9dc8678db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fc32e636115e5231c1c31f991e03db9dc8678db..pull/572482/head))
Merge: [`d447e2984d7e344d70f22425116ff1ad91c19f25`](https://github.com/NixOS/nixpkgs/commit/d447e2984d7e344d70f22425116ff1ad91c19f25)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39682158607/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7xspg6k9jaqs6pss7mc377flb2cyvl12-retroarch-with-cores-1.22.2 \
  /nix/store/jyzcwl4x42x7f3j3jbafgzcscq8h3in9-libretro-opera-0-unstable-2026-10-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6bdw54zjk41mxcfxf2dqb2d3970w9l7-libretro-opera-0-unstable-2026-10-12 \
  /nix/store/qnw3kzl0jnf7a9lf31lyv2zwhilfc0ia-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libretro.opera
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libretro.opera
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
