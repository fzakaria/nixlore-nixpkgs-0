From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.338.0 -> 2.338.1
Date: Fri, 30 Oct 2026 10:45:18 +0000
Message-ID: <579194.c6520799065@nixpkgs.nixlore.dev>
In-Reply-To: <579194@nixpkgs.nixlore.dev>
References: <579194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579194#issuecomment-6520799065
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579194`
Commit: [`90338b7343e0e48c0712dd541cd6c03c8162daf0`](https://github.com/NixOS/nixpkgs/commit/90338b7343e0e48c0712dd541cd6c03c8162daf0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90338b7343e0e48c0712dd541cd6c03c8162daf0..pull/579194/head))
Merge: [`b9d1c8b3f094caf21cab5531a91fe1ebd03b19dc`](https://github.com/NixOS/nixpkgs/commit/b9d1c8b3f094caf21cab5531a91fe1ebd03b19dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41041582616/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fdm30hd410lyz0h1b24kmmi4xwlzlskg-github-runner-2.338.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4qfq6gc7ycpl575c8wpcadwhbbmlcm4a-github-runner-2.338.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-runner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-runner

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- github-runner
