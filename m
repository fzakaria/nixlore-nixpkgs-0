From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.duo-client: 5.5.0 -> 5.7.0
Date: Sat, 31 Oct 2026 12:20:35 +0000
Message-ID: <494671.c6543284714@nixpkgs.nixlore.dev>
In-Reply-To: <494671@nixpkgs.nixlore.dev>
References: <494671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494671#issuecomment-6543284714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 494671`
Commit: [`432eb9e4fdb4d9ee067aa52eb9af3f34ce09d733`](https://github.com/NixOS/nixpkgs/commit/432eb9e4fdb4d9ee067aa52eb9af3f34ce09d733) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/432eb9e4fdb4d9ee067aa52eb9af3f34ce09d733..pull/494671/head))
Merge: [`96ff988176050783811ba240c79a785412504059`](https://github.com/NixOS/nixpkgs/commit/96ff988176050783811ba240c79a785412504059)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41198911830/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9zvsbs2z18y06s029ndzsmwm4578bar-python3.14-duo-client-5.7.0-dist \
  /nix/store/vfi9ash8ijz2xx7nk0g6wma2hgh883d3-python3.13-duo-client-5.7.0 \
  /nix/store/bp7n2ibrmypqk72q3f3zs4y9mqgabxb7-python3.13-duo-client-5.7.0-dist \
  /nix/store/sqynif030v2042dbimn39sbp3jrpaaid-authentik-2026.5.6 \
  /nix/store/4nalf62h6db32bx63pgfknzz8yvzc5y5-python3.14-duo-client-5.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7dsdsn0pvs6bgp699zmjqj2iyn6nk99k-python3.13-duo-client-5.7.0 \
  /nix/store/3ga7a1l28iry6gc3ld1dz1kanhcxwax8-python3.14-duo-client-5.7.0-dist \
  /nix/store/qs1pzrjpwv6191lv6vrx3ggq0w9fkh3i-authentik-2026.5.6 \
  /nix/store/q1cyk68nmh46m547pdaw6bqgj2dwsi5b-python3.14-duo-client-5.7.0 \
  /nix/store/74s42cbljzyrc16i7x1yb0205r23bp4x-python3.13-duo-client-5.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hzynrq6gvnwjza3bxyc9qwdkb4gydyny-python3.13-duo-client-5.7.0 \
  /nix/store/2qfi35gik5cxf4kp77y0dwagk2l7607d-python3.14-duo-client-5.7.0-dist \
  /nix/store/6z52243jjy03340rwg3bpqsl8glp2ljc-python3.14-duo-client-5.7.0 \
  /nix/store/3825c6ipz3q00d4nyd6w9v86hj2bjs6n-python3.13-duo-client-5.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.duo-client
- python313Packages.duo-client
- authentik

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.duo-client
- python314Packages.duo-client
- authentik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.duo-client
- python314Packages.duo-client
