From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zef: 1.1.3 -> 1.1.4
Date: Thu, 22 Oct 2026 15:13:24 +0000
Message-ID: <564420.c6344208105@nixpkgs.nixlore.dev>
In-Reply-To: <564420@nixpkgs.nixlore.dev>
References: <564420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564420#issuecomment-6344208105
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564420`
Commit: [`ab064167b792686c54207a13714bfe7bd899bccf`](https://github.com/NixOS/nixpkgs/commit/ab064167b792686c54207a13714bfe7bd899bccf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab064167b792686c54207a13714bfe7bd899bccf..pull/564420/head))
Merge: [`5005fff9b8fc254bcef367823066ef51ee6b9308`](https://github.com/NixOS/nixpkgs/commit/5005fff9b8fc254bcef367823066ef51ee6b9308)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39800303768/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/my7w736lnbjfcq91ndwxf3q47qfd4wll-zef-1.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3zdns86xpkvii9zc85grb1qaz6pgk0w-zef-1.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zef

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zef

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zef
