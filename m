From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-runtime-inmem: 0.34.1 -> 0.36.0
Date: Thu, 22 Oct 2026 07:16:51 +0000
Message-ID: <568861.c6335072426@nixpkgs.nixlore.dev>
In-Reply-To: <568861@nixpkgs.nixlore.dev>
References: <568861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568861#issuecomment-6335072426
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568861`
Commit: [`5c5a24207e5e140bdc9fb187f2d05eec58c333a2`](https://github.com/NixOS/nixpkgs/commit/5c5a24207e5e140bdc9fb187f2d05eec58c333a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c5a24207e5e140bdc9fb187f2d05eec58c333a2..pull/568861/head))
Merge: [`cf40259d1e67499fa3eba1232c565eb8bc5779be`](https://github.com/NixOS/nixpkgs/commit/cf40259d1e67499fa3eba1232c565eb8bc5779be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39633484622/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kjhxffbvh4maycak5h6zhlrg7fi6ms9c-python3.14-langgraph-cli-0.4.35-dist \
  /nix/store/if2acazg2b2kdh5x0bq52vad40dqnjkp-python3.14-langgraph-runtime-inmem-0.36.0 \
  /nix/store/gavr4irkl1ybgyfai13fw52kdxf7bl51-python3.14-langgraph-cli-0.4.35 \
  /nix/store/3890yqpmhyw9q8iimsnpc88910gzb6gw-python3.13-langgraph-runtime-inmem-0.36.0 \
  /nix/store/0ynx723wr3isbqhxjfpz6swlj17rihl1-python3.14-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/29zw4g44dj3w7kbs8hhp716gz1an6cxk-python3.13-langgraph-cli-0.4.35 \
  /nix/store/dkckig7csnc2s6dhswpghhyj3di7pqf5-python3.13-langgraph-cli-0.4.35-dist \
  /nix/store/5iqsmsf91amakaiy9rd5vd004lzljcsd-python3.14-langgraph-cli-0.4.35-dist \
  /nix/store/1ankafgygiwksrm578r826skfr5f17p9-python3.13-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/z2dvabrickn2fj5hsn46mi38lwjx1q78-python3.14-langgraph-cli-0.4.35
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ysn81c6w9mfsyd4zxdmd57n5sjx4qsj9-python3.13-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/zcg1pjs03r9a1d81yb3xp6i70ywglkgp-python3.14-langgraph-cli-0.4.35 \
  /nix/store/7z0y22z7f3w900rmm9mnladdrg9zbfck-python3.14-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/0ai9yikriz8f947vv1i1n3djb4k679nr-python3.13-langgraph-cli-0.4.35 \
  /nix/store/ri7yvww7hivm1x5bhbsgxphvj8x49d4w-python3.14-langgraph-cli-0.4.35 \
  /nix/store/lnjdqzyba0px31j123aygqvx5wp90l3x-python3.13-langgraph-cli-0.4.35-dist \
  /nix/store/8fg518kiqwf8lplw8iznq7bx7b232lzb-python3.14-langgraph-cli-0.4.35-dist \
  /nix/store/x3023bgqz8bvm40nh0iv90yphwaijwrh-python3.13-langgraph-runtime-inmem-0.36.0 \
  /nix/store/ffcg5306nrfk8sfhj0gwzaccaza74gn4-python3.14-langgraph-cli-0.4.35-dist \
  /nix/store/jqs6wmgp7yrid60lka2s1czq3rr55asa-python3.14-langgraph-runtime-inmem-0.36.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/75zzhrrjd8k99ig143989jq2ghwccbah-python3.14-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/x8dkjlnrhqqh19xxiq8h4lckl5gkdgv8-python3.13-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/8i1vk6h1mykdr2n21n064s4niqfq7xwk-python3.14-langgraph-runtime-inmem-0.36.0 \
  /nix/store/n4v27xwb67wf928zpck81y6k0nm9jd2c-python3.14-langgraph-cli-0.4.35 \
  /nix/store/km2h19ma3gydppxiwmw14hpx2hinw5y0-python3.13-langgraph-cli-0.4.35 \
  /nix/store/gh2d7532nmcb004apw20lw8c2rp9zcvl-python3.14-langgraph-cli-0.4.35 \
  /nix/store/q2xdxv979kp1n6j7nwwb7hig77z298xh-python3.14-langgraph-cli-0.4.35-dist \
  /nix/store/sdasgjzkjrnkizv2d04nx6kwf3dql5w4-python3.13-langgraph-cli-0.4.35-dist \
  /nix/store/v6fs0xjmvf0jrxwpidcdxxkdy55nib40-python3.13-langgraph-runtime-inmem-0.36.0 \
  /nix/store/k3221s6xpdzdw1g05ycb9x5jx9f3adn5-python3.14-langgraph-cli-0.4.35-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-cli
- langgraph-cli
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-cli

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-cli
- langgraph-cli
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- langgraph-cli
- python313Packages.langgraph-cli
- python313Packages.langgraph-runtime-inmem
- python314Packages.langgraph-cli
- python314Packages.langgraph-runtime-inmem
