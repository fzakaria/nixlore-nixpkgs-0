From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: fix build with C++20
Date: Wed, 30 Sep 2026 06:34:31 +0000
Message-ID: <568501.c5905553741@nixpkgs.nixlore.dev>
In-Reply-To: <568501@nixpkgs.nixlore.dev>
References: <568501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568501#issuecomment-5905553741
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568501`
Commit: [`f62799aa0360fa7c66d969d3c7e88b829d4d5506`](https://github.com/NixOS/nixpkgs/commit/f62799aa0360fa7c66d969d3c7e88b829d4d5506) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f62799aa0360fa7c66d969d3c7e88b829d4d5506..pull/568501/head))
Merge: [`77941ed7b200b3f0ee0e17f4eacb28b7a42fe4e0`](https://github.com/NixOS/nixpkgs/commit/77941ed7b200b3f0ee0e17f4eacb28b7a42fe4e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/36677723796/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qyl4i13wlng0956hhxr08v3pm2h127y-wahay-0.2 \
  /nix/store/5hh8p5hpsdcdg16v70cwwg9761yv9cqm-mumble-1.5.915
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pvrmj8z6bkj7f6w4bah44spyb29ddzyj-wahay-0.2 \
  /nix/store/k2201mnizka5swz6klfh2xnhxw6fwzx0-mumble-1.5.915
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mumble
- wahay

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mumble
- wahay

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mumble
