From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tombi: 1.9.5 -> 1.10.0
Date: Sat, 07 Nov 2026 07:43:32 +0000
Message-ID: <584208.c6704056402@nixpkgs.nixlore.dev>
In-Reply-To: <584208@nixpkgs.nixlore.dev>
References: <584208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584208#issuecomment-6704056402
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584208`
Commit: [`5d09e2fdca3ed375d54c2de736d6f89308052b60`](https://github.com/NixOS/nixpkgs/commit/5d09e2fdca3ed375d54c2de736d6f89308052b60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d09e2fdca3ed375d54c2de736d6f89308052b60..pull/584208/head))
Merge: [`1f156c696b237925fddb1078a460292ed6b75dc3`](https://github.com/NixOS/nixpkgs/commit/1f156c696b237925fddb1078a460292ed6b75dc3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42351911216/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6sa6wabqb5qydi5vcj47d3pfx37z3qng-tombi-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pg655v7r6j0r48xz4rbypkfj2jl5l7p0-tombi-1.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rq8gmf6grj44sdl9500m7fn3a8d8mynp-tombi-1.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tombi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tombi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tombi
