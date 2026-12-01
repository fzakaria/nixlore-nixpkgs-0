From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-sat: 1.9.dev15 -> 1.9.dev25
Date: Tue, 01 Dec 2026 09:27:19 +0000
Message-ID: <595845.c7306724552@nixpkgs.nixlore.dev>
In-Reply-To: <595845@nixpkgs.nixlore.dev>
References: <595845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595845#issuecomment-7306724552
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 595845`
Commit: [`f39125cafc6babc5152a49b812e3483735cc03d7`](https://github.com/NixOS/nixpkgs/commit/f39125cafc6babc5152a49b812e3483735cc03d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f39125cafc6babc5152a49b812e3483735cc03d7..pull/595845/head))
Merge: [`466e36a4907be26d42b7562394a0672969cb261b`](https://github.com/NixOS/nixpkgs/commit/466e36a4907be26d42b7562394a0672969cb261b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46615566700/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2fahncfl2xsmvpg0cgybqai8si2ynnzy-python3.14-python-sat-1.9.dev25-dist \
  /nix/store/1slpc0hbmi0cw309brjlpwmz9d5li2nd-python3.14-python-sat-1.9.dev25 \
  /nix/store/dgxlbj9b4cy3al6nl4b26zw0svfmmzmr-python3.13-python-sat-1.9.dev25-dist \
  /nix/store/hazhwvzgjdbni85smjbiya92z4h6j1vq-python3.13-python-sat-1.9.dev25
```
---
### `aarch64-linux`

  :x: 1 package failed to build:

- portmod

  :white_check_mark: 2 packages built:

- python313Packages.python-sat
- python314Packages.python-sat
