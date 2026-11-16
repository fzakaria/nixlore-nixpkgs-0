From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetrim: 0.0.2 -> 0.0.3
Date: Mon, 16 Nov 2026 22:20:48 +0000
Message-ID: <589042.c6931127211@nixpkgs.nixlore.dev>
In-Reply-To: <589042@nixpkgs.nixlore.dev>
References: <589042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589042#issuecomment-6931127211
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589042`
Commit: [`a0eb0a8c2e0e2eeb4ebd7359a6f2eb8f48b10130`](https://github.com/NixOS/nixpkgs/commit/a0eb0a8c2e0e2eeb4ebd7359a6f2eb8f48b10130) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0eb0a8c2e0e2eeb4ebd7359a6f2eb8f48b10130..pull/589042/head))
Merge: [`c33939b1e62e6aaa0136fc9728fda491f4e229f2`](https://github.com/NixOS/nixpkgs/commit/c33939b1e62e6aaa0136fc9728fda491f4e229f2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43967315626/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/winzpya8n4bhapipdfhalxa2i4k97jgs-kubetrim-0.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gga84l7ipqzvxsgy2p9x0wy7a0mkzjb1-kubetrim-0.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s0a9sx7migallnncx50ly05lsj4d9276-kubetrim-0.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubetrim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubetrim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubetrim
