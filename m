From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.genai-prices: 0.2.3 -> 0.3.0
Date: Thu, 26 Nov 2026 03:54:30 +0000
Message-ID: <592840.c7182126766@nixpkgs.nixlore.dev>
In-Reply-To: <592840@nixpkgs.nixlore.dev>
References: <592840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592840#issuecomment-7182126766
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592840`
Commit: [`c07d372a911555a847cdb5134af03fdff5b590de`](https://github.com/NixOS/nixpkgs/commit/c07d372a911555a847cdb5134af03fdff5b590de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c07d372a911555a847cdb5134af03fdff5b590de..pull/592840/head))
Merge: [`2bd2202dec6ecd2fec1cf096a616ba6d74ece317`](https://github.com/NixOS/nixpkgs/commit/2bd2202dec6ecd2fec1cf096a616ba6d74ece317)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45750392280/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pjf8gxh71jny73z0ky7f08dvy6ada5v9-python3.14-genai-prices-0.2.5-dist \
  /nix/store/2ip6cmk05v5y09g4284r02w7gmf0iy3r-python3.13-genai-prices-0.2.5-dist \
  /nix/store/a3v48ds14gdpwx4x7ih60nafzfjki788-python3.13-pydantic-ai-harness-2.54.0 \
  /nix/store/0z9cbkmncy7z0g9ay0jbw1pixvqdhdql-python3.14-pydantic-ai-harness-2.54.0 \
  /nix/store/cl06nw97yn0mbas3isa6wx1h1yvpda9x-oterm-0.26.1-dist \
  /nix/store/sspjdxawfj2zvzhnf9v98h4iscx9rdqn-python3.13-pydantic-ai-harness-2.54.0-dist \
  /nix/store/6v9jdbg4s2pi19ibkiyc035rfp12ba4n-python3.13-pydantic-ai-slim-2.54.0 \
  /nix/store/20hnkb0sv9bqkck1gzf47azgray8qw29-python3.14-pydantic-ai-slim-2.54.0 \
  /nix/store/fsp93rk2lmfbwm9g9dld9jcbzkf71nmv-python3.13-genai-prices-0.2.5 \
  /nix/store/w4xfkvrrd0lsbxyg1ksx0a319pw4vbcv-adscan-14.0.0 \
  /nix/store/7drvm0cfvabci03g0b13z49cc4kp0xxz-python3.14-pydantic-ai-harness-2.54.0-dist \
  /nix/store/qfn20337ja1ivvmbx2jk7i2545img9xz-python3.14-genai-prices-0.2.5 \
  /nix/store/lknvzkkyvgw1iwlcvcz5hdyyiviyq592-oterm-0.26.1 \
  /nix/store/1p51zf8xpdq4rr4ci9aqyb17lzpy06cr-python3.14-pydantic-ai-slim-2.54.0-dist \
  /nix/store/y6qhcrv4gg5gyd79rp7xv3qr0hhpswzf-python3.13-pydantic-ai-slim-2.54.0-dist \
  /nix/store/jbjwlzqawpjkqjagh7fqz2birn7wflhp-adscan-14.0.0-dist \
  /nix/store/cpc7hx6rxid4xxyqzwkfggpn21gpz7rv-lasuite-docs-6.1.0 \
  /nix/store/3v8vc997z9sk8j834m8razzz0w6m19md-lasuite-docs-6.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2lilrspdrgsy5nbl5nwgs7l8y1l6prk0-python3.13-pydantic-ai-harness-2.54.0 \
  /nix/store/8jqr2968p00iwf61s4ccb2fcacl13vxc-python3.14-pydantic-ai-harness-2.54.0-dist \
  /nix/store/6znx7gwb5ry1mckkl7qb35wrq22ajhx2-lasuite-docs-6.1.0 \
  /nix/store/p3l1jym3gfrigd8nd2m8pd1zv0im31nk-python3.13-genai-prices-0.2.5 \
  /nix/store/mp662lblx07y9ld5n6y1fv3hdqajjc9g-adscan-14.0.0 \
  /nix/store/fy9vdm9lm2vqxzk4acmw69xipjvq9z8z-python3.14-genai-prices-0.2.5 \
  /nix/store/vgpf47c0plsdnnr4wmhqrf0656av5qxw-oterm-0.26.1-dist \
  /nix/store/zv03qhq2mblw15m709cb1n3mdw2hvqfg-lasuite-docs-6.1.0-dist \
  /nix/store/pdrn5iys1bcv5qxzb5d77gngj6349fkq-python3.13-pydantic-ai-slim-2.54.0-dist \
  /nix/store/vw7haqf2dj0cz95ym9q8lb51wzcfnxbh-python3.13-genai-prices-0.2.5-dist \
  /nix/store/x2nhd6qwakf88arfsw619f1h92bg6lq4-adscan-14.0.0-dist \
  /nix/store/7if3m3hx20hdvx7wy6s20826s9rcnck6-oterm-0.26.1 \
  /nix/store/pr2rw22ajin51ai86p5h4ki04vzzavad-python3.14-genai-prices-0.2.5-dist \
  /nix/store/alk9wvzx71x3la0wxrjhljql3iffgi2c-python3.14-pydantic-ai-slim-2.54.0 \
  /nix/store/kqfpdlslgqmqq0qyg1mnr65qgiflyj13-python3.14-pydantic-ai-harness-2.54.0 \
  /nix/store/r9dxk8q6zrjdrrlwrpnz6hw67b7b4jam-python3.14-pydantic-ai-slim-2.54.0-dist \
  /nix/store/283m9mcjhk3s7aj2r2kyci1jwv9iifhy-python3.13-pydantic-ai-harness-2.54.0-dist \
  /nix/store/0f1p37dggiadjw7jiqmc2ykcx799dhrb-python3.13-pydantic-ai-slim-2.54.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1j3zgcxax56kkyr2w3w5g5lykkvf9x92-python3.13-pydantic-ai-harness-2.54.0-dist \
  /nix/store/jb2kmk58cjd2ifgvxjwczlj8a28vxmcs-python3.13-pydantic-ai-slim-2.54.0-dist \
  /nix/store/i9j3gf0fy1j495hfngqhx1576x0m3f8s-oterm-0.26.1-dist \
  /nix/store/5igxmx29vpmbvzajrm4yrwl6khm1f11w-oterm-0.26.1 \
  /nix/store/akgz6mfkmqz344wcm963g3r1s63rfczw-python3.14-genai-prices-0.2.5-dist \
  /nix/store/5h2ygh05ampixjwxrq6k2vz5ibp1bq58-python3.13-genai-prices-0.2.5-dist \
  /nix/store/rqd2b0hdr77lyaxnk2n5djk4yhdqf3sp-python3.14-pydantic-ai-slim-2.54.0-dist \
  /nix/store/qi6hq0hl2yzinvrnmf1qlbpvndfv508s-python3.13-genai-prices-0.2.5 \
  /nix/store/hsybjs3ab533s6rbm71sf1aaaggv0s9b-python3.13-pydantic-ai-harness-2.54.0 \
  /nix/store/albgnww5ddw9x64s3fcig0n73l227m2h-python3.14-pydantic-ai-harness-2.54.0-dist \
  /nix/store/24fb47hv36yv79x8nf0ss8rhj3qidjpq-python3.14-genai-prices-0.2.5 \
  /nix/store/qk70qqbbd95air3agba49w896iycwipr-python3.13-pydantic-ai-slim-2.54.0 \
  /nix/store/fd1b6bqnh5f2yvgzf3h5msqga2jh853l-python3.14-pydantic-ai-harness-2.54.0 \
  /nix/store/9k3szmqf3ziv1wcq21cmh5p0ss9ppqhd-python3.14-pydantic-ai-slim-2.54.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- oterm
- python313Packages.genai-prices
- python313Packages.pydantic-ai-harness
- python313Packages.pydantic-ai-slim
- python314Packages.genai-prices
- python314Packages.pydantic-ai-harness
- python314Packages.pydantic-ai-slim
- adscan
- lasuite-docs

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- oterm
- python313Packages.genai-prices
- python313Packages.pydantic-ai-harness
- python313Packages.pydantic-ai-slim
- adscan
- python314Packages.genai-prices
- python314Packages.pydantic-ai-slim
- python314Packages.pydantic-ai-harness
- lasuite-docs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- oterm
- python313Packages.genai-prices
- python313Packages.pydantic-ai-harness
- python313Packages.pydantic-ai-slim
- python314Packages.genai-prices
- python314Packages.pydantic-ai-harness
- python314Packages.pydantic-ai-slim
