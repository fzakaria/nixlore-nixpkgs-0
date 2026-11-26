From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyxnat: 1.6.4 -> 1.6.5
Date: Thu, 26 Nov 2026 01:29:28 +0000
Message-ID: <593320.c7179823152@nixpkgs.nixlore.dev>
In-Reply-To: <593320@nixpkgs.nixlore.dev>
References: <593320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593320#issuecomment-7179823152
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593320`
Commit: [`f95fd12643be23d08192a04d733c00b2456e9d88`](https://github.com/NixOS/nixpkgs/commit/f95fd12643be23d08192a04d733c00b2456e9d88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f95fd12643be23d08192a04d733c00b2456e9d88..pull/593320/head))
Merge: [`f335f4a392f8aa517fdab3eba743206d6f97741d`](https://github.com/NixOS/nixpkgs/commit/f335f4a392f8aa517fdab3eba743206d6f97741d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45735490095/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c5x0kh5pbn30pk35c4s35gy3jlj4kv8q-python3.13-pyxnat-1.6.5-dist \
  /nix/store/78d2nwjf1j8pqdys4h4x03b46fdsbrr5-python3.14-pyxnat-1.6.5 \
  /nix/store/wd2fvs17xicwqckfxhwaykxs6fs6r7bz-python3.13-pyxnat-1.6.5 \
  /nix/store/hfn85wf0q69n1h0dn0bnx1s5543zgc9x-python3.14-pyxnat-1.6.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dq29wxrrrx6361ql1b5fvj770xhf1cll-python3.13-pyxnat-1.6.5 \
  /nix/store/2nyb4fv2py1zmsmy0nr9cxhmajc5flv0-python3.13-pyxnat-1.6.5-dist \
  /nix/store/0qygwjkkv5vfrhar58826bw677ksp4zl-python3.14-pyxnat-1.6.5 \
  /nix/store/sy3cbzf02lm54lh0afy93d87sbxpv064-python3.14-pyxnat-1.6.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hxv6amys46j2q7zss2yjrfwx03ya82am-python3.14-pyxnat-1.6.5 \
  /nix/store/dp2dcp4wb5abrfvcp8i9r52jdr0vbz6n-python3.13-pyxnat-1.6.5 \
  /nix/store/izlv9wamb60z3q257gcpn5wjj1sllqrp-python3.13-pyxnat-1.6.5-dist \
  /nix/store/n9606fwdlmrkr53crr9hfh5lin2ka7bw-python3.14-pyxnat-1.6.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pyxnat
- python313Packages.pyxnat

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pyxnat
- python313Packages.pyxnat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyxnat
- python314Packages.pyxnat
