From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nameparser: 2.1.0 -> 2.3.0
Date: Fri, 30 Oct 2026 19:12:04 +0000
Message-ID: <561888.c6531419225@nixpkgs.nixlore.dev>
In-Reply-To: <561888@nixpkgs.nixlore.dev>
References: <561888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561888#issuecomment-6531419225
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 561888`
Commit: [`0470ef0875d313d7c59c7c79c9b42e6032c9c802`](https://github.com/NixOS/nixpkgs/commit/0470ef0875d313d7c59c7c79c9b42e6032c9c802) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0470ef0875d313d7c59c7c79c9b42e6032c9c802..pull/561888/head))
Merge: [`e70f151f8c07df6997a1b6bf0f535bcf54cce35a`](https://github.com/NixOS/nixpkgs/commit/e70f151f8c07df6997a1b6bf0f535bcf54cce35a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41112433886/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2mb1r9cqkw96rrnhbys6vxycbwlhx194-python3.14-nameparser-2.3.0-dist \
  /nix/store/3yklv7zi4qazldcj7xhrvjsakv21vlfi-python3.13-nameparser-2.3.0 \
  /nix/store/7s0jxcz67qmxrjkiiyyr337cpk65rnb0-python3.14-nameparser-2.3.0 \
  /nix/store/j9dqymm6qrsy9j1n784ch7g1pidm5n3p-python3.13-nameparser-2.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/51cq8bv1my6rvngxi8zsx7ycl184by24-python3.13-nameparser-2.3.0-dist \
  /nix/store/lb0r8ifzplxwikdjbcbpch69is09i8ic-python3.14-nameparser-2.3.0 \
  /nix/store/g4yv1vysl82vfn6462nc1gqh8v0f1rn0-python3.13-nameparser-2.3.0 \
  /nix/store/x7crhi03lmgfa0qi91r959lbq07xc14y-python3.14-nameparser-2.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2s650fdgfbsham6fpygwm9pssy36bbag-python3.13-nameparser-2.3.0-dist \
  /nix/store/f15bj339w0ax1vhxfqyr0fhczgnhlps2-python3.14-nameparser-2.3.0 \
  /nix/store/895xc7qhcmc3rq8acl04m1d47q7yf7f3-python3.14-nameparser-2.3.0-dist \
  /nix/store/kk8i3daj9b8zniy0m5b2pdr8ywdgf482-python3.13-nameparser-2.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.nameparser
- python314Packages.nameparser

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.nameparser
- python313Packages.nameparser

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.nameparser
- python314Packages.nameparser
