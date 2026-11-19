From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-erlang: 0.21.0 -> 0.23.0
Date: Thu, 19 Nov 2026 00:24:16 +0000
Message-ID: <589929.c6995720191@nixpkgs.nixlore.dev>
In-Reply-To: <589929@nixpkgs.nixlore.dev>
References: <589929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589929#issuecomment-6995720191
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589929`
Commit: [`96e573d3426779761736b004df0feafbd663755a`](https://github.com/NixOS/nixpkgs/commit/96e573d3426779761736b004df0feafbd663755a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96e573d3426779761736b004df0feafbd663755a..pull/589929/head))
Merge: [`6e4912a42f70a1da3b2587471c9367f5df601481`](https://github.com/NixOS/nixpkgs/commit/6e4912a42f70a1da3b2587471c9367f5df601481)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44424649269/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d873gcpwvk9dpvc3gbnb6hkvhagdfymy-diffsitter-0.8.4 \
  /nix/store/xbwq6j9w80npy72rfbzfq3g235y5i1vl-tree-sitter-erlang-0.22.0 \
  /nix/store/rlmshy7b4sl05sf5cxrh265la4snq8y4-python3.14-tree-sitter-erlang-0.22.0 \
  /nix/store/qv00sx3gdqskvv052524xjmgyk99r84k-evil-helix-20250915 \
  /nix/store/7xldwlx99n039mxm785zbzcz7px9dmsx-python3.14-tree-sitter-erlang-0.22.0-dist \
  /nix/store/ix54sxsgz0q23iwl79b55jr034wv6z0a-python3.13-tree-sitter-erlang-0.22.0 \
  /nix/store/wv34n3hqkyqqs867z205s28sgn3nljrf-steelix-0-unstable-2026-10-22 \
  /nix/store/671jgzh8vhn0niw033snwanhdh48b0wz-python3.13-tree-sitter-erlang-0.22.0-dist \
  /nix/store/jjy5j156n3d7x04x8mdkywvf718pmjkh-helix-25.07.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4kg47mh73jqz4ci7yz347whr3ryb7362-python3.13-tree-sitter-erlang-0.22.0-dist \
  /nix/store/ghzdd528zdds3w1csi7b7diam7ldja67-helix-25.07.1 \
  /nix/store/w8sd1yxsfsbccc1hkd1wy4a13rlgwdrc-python3.14-tree-sitter-erlang-0.22.0-dist \
  /nix/store/v5w7qg9svkbd2vy8k64n8zx6hi87kw2c-evil-helix-20250915 \
  /nix/store/w2pg6fk2wldg5p5j9svd4sn25ila3ykw-steelix-0-unstable-2026-10-22 \
  /nix/store/lfghfc321b9dv5w0jpq1zpi9kn4hq4lh-diffsitter-0.8.4 \
  /nix/store/v38ih1pwlw2d9a2czna1r8p9vxc25v9j-python3.14-tree-sitter-erlang-0.22.0 \
  /nix/store/acarvxxvswl9s8k12rmjyg36bf131bj8-tree-sitter-erlang-0.22.0 \
  /nix/store/agn0v56q2pdn7zqj9a6xanzlrpb606jz-python3.13-tree-sitter-erlang-0.22.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vp7102pncd7pd70glwv51q4fcqkmp67k-python3.14-tree-sitter-erlang-0.22.0-dist \
  /nix/store/2ryg7v3vxpzsbbi3mj5vm45hy0y7jbmr-python3.13-tree-sitter-erlang-0.22.0-dist \
  /nix/store/i3i5kjaviisfmy71yx0xiyqldnlc1wp0-python3.13-tree-sitter-erlang-0.22.0 \
  /nix/store/80k9n0mijik61i9w60vxl4r33jznz4bi-helix-25.07.1 \
  /nix/store/fl8fzr0iw0dq08iagyb7xvw7k80iflq5-steelix-0-unstable-2026-10-22 \
  /nix/store/jfp3phaf3lbibvpvb26mvr8gprv86jpg-evil-helix-20250915 \
  /nix/store/d232a227sd03z8nz29s59iji7rpqqvx3-python3.14-tree-sitter-erlang-0.22.0 \
  /nix/store/qwxfjv20wvv83vlisnhayzk29d5vjc7z-diffsitter-0.8.4 \
  /nix/store/xr1sc01idq0amqqnrf14xharka68r4fn-tree-sitter-erlang-0.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-erlang
- python314Packages.tree-sitter-grammars.tree-sitter-erlang
- python313Packages.tree-sitter-grammars.tree-sitter-erlang

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- helix
- evil-helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-erlang
- python313Packages.tree-sitter-grammars.tree-sitter-erlang
- python314Packages.tree-sitter-grammars.tree-sitter-erlang

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-erlang
- python314Packages.tree-sitter-grammars.tree-sitter-erlang
- steelix
- tree-sitter-grammars.tree-sitter-erlang
