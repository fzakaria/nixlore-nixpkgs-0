From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: 1.40.0 -> 2.0.0
Date: Sat, 28 Nov 2026 03:35:59 +0000
Message-ID: <594363.c7233205145@nixpkgs.nixlore.dev>
In-Reply-To: <594363@nixpkgs.nixlore.dev>
References: <594363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594363#issuecomment-7233205145
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594363`
Commit: [`8e2c5c0d871dcaf7b1573295252b07e75cc85db2`](https://github.com/NixOS/nixpkgs/commit/8e2c5c0d871dcaf7b1573295252b07e75cc85db2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e2c5c0d871dcaf7b1573295252b07e75cc85db2..pull/594363/head))
Merge: [`898575dedd2d22a6c604aba8075e6373349fa8a6`](https://github.com/NixOS/nixpkgs/commit/898575dedd2d22a6c604aba8075e6373349fa8a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46101357996/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6x4jnmg66rrqpz77xpkr1vcy0phkzw7-omnisharp-roslyn-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jf3j3i7br2iyzqfaj1pnmcgvgk66j9kn-omnisharp-roslyn-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- omnisharp-roslyn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- omnisharp-roslyn

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- omnisharp-roslyn
