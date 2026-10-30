From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.returns: 0.29.0 -> 0.30.0
Date: Fri, 30 Oct 2026 07:43:35 +0000
Message-ID: <580016.c6517596680@nixpkgs.nixlore.dev>
In-Reply-To: <580016@nixpkgs.nixlore.dev>
References: <580016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580016#issuecomment-6517596680
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580016`
Commit: [`53c431dc02f0135392812049d45b7f5b30c21022`](https://github.com/NixOS/nixpkgs/commit/53c431dc02f0135392812049d45b7f5b30c21022) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53c431dc02f0135392812049d45b7f5b30c21022..pull/580016/head))
Merge: [`5da81325e0fa54e49df20edec32c71b177a9105b`](https://github.com/NixOS/nixpkgs/commit/5da81325e0fa54e49df20edec32c71b177a9105b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41020551351/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1k9x7ff6n214l8af4b2v66k3zl43fkwg-python3.14-returns-0.30.0-dist \
  /nix/store/fl3s0s7zkb9w9wpy744v52sbjrwknczd-python3.13-returns-0.30.0-dist \
  /nix/store/qs34jl4grjxczc935a7g8pjvnvjs1rc0-yutto-2.3.1 \
  /nix/store/jn0lfxdzm6db65b1j4a6ldqlx9wsnqyf-yutto-2.3.1-dist \
  /nix/store/lhhxyi9mr6iymxv4k69d8229dadbsfjk-python3.14-returns-0.30.0 \
  /nix/store/ja0r99bbg7k150k2sbhkl71i1pai3dzd-python3.13-returns-0.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l1m3ilkysvfhm1p48jl68cg1kj1szalr-yutto-2.3.1-dist \
  /nix/store/gadd7ck0wwhyyd2xp6k2lydmc1ix0l4p-python3.13-returns-0.30.0 \
  /nix/store/s8rfd3mn9bca80726a7qdkglpjnzxysz-python3.13-returns-0.30.0-dist \
  /nix/store/i4sjv8gy0mzrwa56y0ss45wxid9dj3ii-python3.14-returns-0.30.0-dist \
  /nix/store/hgqxhjmrqi71xpbmrsb06j0l8ffy85gv-python3.14-returns-0.30.0 \
  /nix/store/qs08z5j5kzxm3mncna2na2280c3f1iva-yutto-2.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2cmk8s6nl3y297zvvxv4p3hyz8ar7lbg-python3.14-returns-0.30.0-dist \
  /nix/store/i0k4hk34b8lc1xkm314aiq4yixfnrfg7-python3.14-returns-0.30.0 \
  /nix/store/abi7iqfdyffyqgjzpixykavqrdbw8b6s-yutto-2.3.1 \
  /nix/store/vfw8chnqrmy1iyla4wmna86azr80yy5q-python3.13-returns-0.30.0-dist \
  /nix/store/6csqzwrhpl0fd885lfr9jrckfx2z6qhy-python3.13-returns-0.30.0 \
  /nix/store/lykwrhl0idi8gcjf3m3mxs9ahv9fd8dn-yutto-2.3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.returns
- python313Packages.returns
- yutto

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.returns
- python313Packages.returns
- yutto

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.returns
- python314Packages.returns
- yutto
