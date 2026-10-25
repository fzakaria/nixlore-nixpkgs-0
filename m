From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: 0.4.4 -> 0.5.4
Date: Sun, 25 Oct 2026 01:21:08 +0000
Message-ID: <576330.c6391876765@nixpkgs.nixlore.dev>
In-Reply-To: <576330@nixpkgs.nixlore.dev>
References: <576330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576330#issuecomment-6391876765
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576330`
Commit: [`b99c2f33a3bf2f11f4b6ef724663d32f73b9d2c5`](https://github.com/NixOS/nixpkgs/commit/b99c2f33a3bf2f11f4b6ef724663d32f73b9d2c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b99c2f33a3bf2f11f4b6ef724663d32f73b9d2c5..pull/576330/head))
Merge: [`2a2a5b7e847a796523f696c8b52f7185e9e50787`](https://github.com/NixOS/nixpkgs/commit/2a2a5b7e847a796523f696c8b52f7185e9e50787)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40149352130/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ry689z6bmifz0jpb1ac90gs76aik1a9a-chawan-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1m71vzhxxbc9c80v7k1k04xvz8mhqmgg-chawan-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v80k3f3y2qn8hc6ykwigbwlhcnj3j88d-chawan-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chawan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chawan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chawan
