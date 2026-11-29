From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arity: 0.31.0 -> 0.32.0
Date: Sun, 29 Nov 2026 06:39:19 +0000
Message-ID: <594865.c7251986836@nixpkgs.nixlore.dev>
In-Reply-To: <594865@nixpkgs.nixlore.dev>
References: <594865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594865#issuecomment-7251986836
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594865`
Commit: [`3ac28fa9bd186682463ca3c93a488b5203222500`](https://github.com/NixOS/nixpkgs/commit/3ac28fa9bd186682463ca3c93a488b5203222500) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ac28fa9bd186682463ca3c93a488b5203222500..pull/594865/head))
Merge: [`9748eb8ac5bc39877f9ae4a784fe75b7b733040e`](https://github.com/NixOS/nixpkgs/commit/9748eb8ac5bc39877f9ae4a784fe75b7b733040e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230482512/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zns37bdnx0wb0ivwicy98c8a573brxs-arity-0.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q8zlxja585rcryqqxczgfdhrjb9a4jrc-arity-0.32.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arity

---
### `aarch64-linux`

  :x: 1 package failed to build:

- arity

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- arity
