From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bgpq4: 1.16 -> 1.17
Date: Fri, 20 Nov 2026 21:45:24 +0000
Message-ID: <590692.c7051368974@nixpkgs.nixlore.dev>
In-Reply-To: <590692@nixpkgs.nixlore.dev>
References: <590692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590692#issuecomment-7051368974
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590692`
Commit: [`8eab058ddaec7b4efb094675bb782da54f60cc22`](https://github.com/NixOS/nixpkgs/commit/8eab058ddaec7b4efb094675bb782da54f60cc22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8eab058ddaec7b4efb094675bb782da54f60cc22..pull/590692/head))
Merge: [`3625f39c410272251e6a24562ae9e85bbc54c199`](https://github.com/NixOS/nixpkgs/commit/3625f39c410272251e6a24562ae9e85bbc54c199)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44821177231/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/df7ymnqc1ppxm39zkszvvdlvz0cc1nsy-python3.14-arouteserver-1.23.2 \
  /nix/store/c8hqizihf6c1br7898flpn9szbkrnh0d-bgpq4-1.17 \
  /nix/store/k0n3cr1rwzw234wqb2sl9njrjgjgddrj-python3.14-arouteserver-1.23.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5843r54bdw5zb0hkyg05lhb63ykmfpda-python3.14-arouteserver-1.23.2-dist \
  /nix/store/svsxdj9mg5krgcmp49g50i8yk8khzqqc-python3.14-arouteserver-1.23.2 \
  /nix/store/xfc8p976k2c3scfb67dq788mh7pgvnva-bgpq4-1.17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/imsmdpkzkyn90jkn97nwspc77q27vbfw-bgpq4-1.17
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bgpq4
- arouteserver

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bgpq4
- arouteserver

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- arouteserver

  :white_check_mark: 1 package built:

- bgpq4
