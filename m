From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ixwebsocket: 12.0.1 -> 12.1.0
Date: Wed, 18 Nov 2026 18:31:20 +0000
Message-ID: <589995.c6987824730@nixpkgs.nixlore.dev>
In-Reply-To: <589995@nixpkgs.nixlore.dev>
References: <589995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589995#issuecomment-6987824730
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589995`
Commit: [`8b3b9c2ee3effbb5b209587f560057bcbbd2e0d0`](https://github.com/NixOS/nixpkgs/commit/8b3b9c2ee3effbb5b209587f560057bcbbd2e0d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b3b9c2ee3effbb5b209587f560057bcbbd2e0d0..pull/589995/head))
Merge: [`7c60186301bb3ea9f810017f89909d4ed9893f9f`](https://github.com/NixOS/nixpkgs/commit/7c60186301bb3ea9f810017f89909d4ed9893f9f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44366796450/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7y6vlhv6pz59p2lyh5h4bjwjr1jnvnba-ixwebsocket-12.1.0 \
  /nix/store/0hvmdcanr6wmvxyl30y7pdz2n9m7935i-apcpp-0-unstable-2026-08-25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/765iiwgndccbjs8kidgxpx57mlfg6mxc-ixwebsocket-12.1.0 \
  /nix/store/jj0brp78qisg5r3cqj732fcd6rl0g7dv-apcpp-0-unstable-2026-08-25
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h3jgsi2qx6dcq5q9z95008ly5rc237lh-apcpp-0-unstable-2026-08-25 \
  /nix/store/11s1hd5803bvrxxpcz4rzsfl0qvyb6bp-ixwebsocket-12.1.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- sm64ap

  :white_check_mark: 2 packages built:

- ixwebsocket
- apcpp

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sm64ap

  :white_check_mark: 2 packages built:

- ixwebsocket
- apcpp

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sm64ap

  :white_check_mark: 2 packages built:

- apcpp
- ixwebsocket
