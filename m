From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lux-cli: 0.55.1 -> 0.55.3
Date: Fri, 27 Nov 2026 11:25:24 +0000
Message-ID: <593997.c7217055730@nixpkgs.nixlore.dev>
In-Reply-To: <593997@nixpkgs.nixlore.dev>
References: <593997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593997#issuecomment-7217055730
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593997`
Commit: [`0193ac02a380afd24024d153f6e203c0b8c9bd7c`](https://github.com/NixOS/nixpkgs/commit/0193ac02a380afd24024d153f6e203c0b8c9bd7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0193ac02a380afd24024d153f6e203c0b8c9bd7c..pull/593997/head))
Merge: [`7dd447cfafec46463ec853137372305d5dbbafa3`](https://github.com/NixOS/nixpkgs/commit/7dd447cfafec46463ec853137372305d5dbbafa3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45980600822/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dnsm64587zsgr16w0jslkls2z25w49pi-lux-lua-0.55.3 \
  /nix/store/wv4cc06pxakah1aagsj6sbkykvpwsy2k-lux-lua-0.55.3 \
  /nix/store/jfl5dx3559shs3xlp28amikvb1sslgac-lux-lua-0.55.3 \
  /nix/store/ya0sbf0rvppl5zcrd3h56x8nsv1wzkkm-lux-lua-0.55.3 \
  /nix/store/jmc4wfzi3cg2i6gmcmascndmd374ql5k-lux-lua-0.55.3 \
  /nix/store/i882kfy3wbrmj45b415najj641pff1vd-lux-lua-0.55.3 \
  /nix/store/7n3cdnrby8da6v7dk60yf6hwawkhlkjz-lux-cli-0.55.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vvwrgm4aij4r88kigw4mnbkvhg50fgf6-lux-lua-0.55.3 \
  /nix/store/ch2sj58yzaw2dq4rj68mwp6x1hxw0f5l-lux-lua-0.55.3 \
  /nix/store/qzx1h8hwxq014qzb779lrj2svmki5dla-lux-lua-0.55.3 \
  /nix/store/jzn5bqcjx8i1k28vxcf2jgmhcq05vgcw-lux-lua-0.55.3 \
  /nix/store/mglz7pq2rzrwyyx4dxn3dngwq1cczcqh-lux-lua-0.55.3 \
  /nix/store/mq4ky21mg7chqj2hrqbifi498h9pz9sx-lux-lua-0.55.3 \
  /nix/store/37c9aylkrh706yyv8l0n6kv57b7qgcy3-lux-cli-0.55.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kskjq03j6xdh2sjijshlpngb0kb03x5q-lux-lua-0.55.3 \
  /nix/store/79p5m8bcgdfn6r24xgjq89v30yk46dyk-lux-lua-0.55.3 \
  /nix/store/v57iqfqx763zm0rh0sgax19dhswisgw6-lux-lua-0.55.3 \
  /nix/store/pcqqkql0lcd9p8c3sq5lahi0jq8iw7s9-lux-lua-0.55.3 \
  /nix/store/s876d7vy7g7nigr5675bvvd85mpd3r64-lux-lua-0.55.3 \
  /nix/store/70861zddfkys7gqwa22qmi7v903v725f-lux-lua-0.55.3
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- lua51Packages.lux-lua
- lua54Packages.lux-lua
- lua55Packages.lux-lua
- luajitPackages.lux-lua
- lua52Packages.lux-lua
- lua53Packages.lux-lua
- lux-cli

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- lua53Packages.lux-lua
- lua54Packages.lux-lua
- lua55Packages.lux-lua
- luajitPackages.lux-lua
- lua51Packages.lux-lua
- lua52Packages.lux-lua
- lux-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- lux-cli

  :white_check_mark: 6 packages built:

- lua51Packages.lux-lua
- lua52Packages.lux-lua
- lua53Packages.lux-lua
- lua54Packages.lux-lua
- lua55Packages.lux-lua
- luajitPackages.lux-lua
