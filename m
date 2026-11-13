From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.genai-prices: 0.2.1 -> 0.2.3
Date: Fri, 13 Nov 2026 07:57:28 +0000
Message-ID: <587380.c6847420096@nixpkgs.nixlore.dev>
In-Reply-To: <587380@nixpkgs.nixlore.dev>
References: <587380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587380#issuecomment-6847420096
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587380`
Commit: [`bc0a51a29485c64ee2b6950af0541fafe5a839c6`](https://github.com/NixOS/nixpkgs/commit/bc0a51a29485c64ee2b6950af0541fafe5a839c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc0a51a29485c64ee2b6950af0541fafe5a839c6..pull/587380/head))
Merge: [`1dcd7321070f387e8cd439cd4779e942abd1ff80`](https://github.com/NixOS/nixpkgs/commit/1dcd7321070f387e8cd439cd4779e942abd1ff80)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43388401378/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ajlm4sh9wnxjz2qlf3sa8maa792zzdj3-python3.13-genai-prices-0.2.3-dist \
  /nix/store/jhba2f6429bbn0fl1xc35q20hq7bkpf9-python3.13-pydantic-ai-slim-2.54.0-dist \
  /nix/store/9gq0997mxn5nn8vym4w3qgxdz1n1c1jy-python3.14-pydantic-ai-slim-2.54.0-dist \
  /nix/store/hr6a975flflhn9ykaqpzvn7xb0gyq5ys-oterm-0.26.0 \
  /nix/store/xsp3k1f8nibqlpbcnay2vivicn90269s-adscan-13.2.0-dist \
  /nix/store/vay4bi5fm66l2lqd31dsw3gxak6iiz5q-python3.14-pydantic-ai-harness-2.54.0 \
  /nix/store/dvxlywbp5ma0g490kr1x74mpwipwlfyn-python3.13-pydantic-ai-harness-2.54.0-dist \
  /nix/store/q332jk44q40ih9fp28l1jbjhc15xx8mh-lasuite-docs-6.0.4-dist \
  /nix/store/4fx7mr9lpqy7g2f3fimgmnchgsj4k6jx-python3.13-pydantic-ai-harness-2.54.0 \
  /nix/store/i0w966mgb16lqqwfsawyp8vwbwi3cggg-python3.13-genai-prices-0.2.3 \
  /nix/store/7lq74b1psgnw9spdrb6yhf6z558kjrfr-python3.13-pydantic-ai-slim-2.54.0 \
  /nix/store/gg4w2fhi59mzjqg1wgnm172wmz641gf5-python3.14-pydantic-ai-harness-2.54.0-dist \
  /nix/store/ncg8zcmia9ji5vs0zvhk5bhjmb3mlrm1-python3.14-genai-prices-0.2.3-dist \
  /nix/store/kry12qy4ab45dck4p9imxvd4g1wx6ifk-oterm-0.26.0-dist \
  /nix/store/9my1l3mfhx9ryjbpjajfr8almsgyvmfl-python3.14-pydantic-ai-slim-2.54.0 \
  /nix/store/4xin0rzgr0yk0c9ygj6is1f1z3s8n03w-lasuite-docs-6.0.4 \
  /nix/store/0ymavaa3ajwzjhlm5zlgsm8lhqyn733r-adscan-13.2.0 \
  /nix/store/nb10fbr5yxb3s2xg856c6gpgfxdkjpx9-python3.14-genai-prices-0.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/03kf74vwbi42gdy5yv8hvv8hwrfdslab-python3.14-pydantic-ai-slim-2.54.0-dist \
  /nix/store/mzl9hv6xnqvx52f4hy37qj8dxlafw6rw-python3.13-pydantic-ai-slim-2.54.0-dist \
  /nix/store/7sz9wixk49gpikqy7nhw99xcqapq82hc-lasuite-docs-6.0.4 \
  /nix/store/168bd1qagqdp4a3q864vj23qzy1h2887-python3.14-pydantic-ai-harness-2.54.0 \
  /nix/store/xg7d0mn9d2z40imlx3qzbnvn6csyn4vy-python3.13-genai-prices-0.2.3 \
  /nix/store/4diprdv3qy2zbcp9bcn8qjg43larmy0g-python3.13-pydantic-ai-harness-2.54.0-dist \
  /nix/store/rcqzfbzv74616kkkycna1zkfxn986gbz-python3.13-pydantic-ai-harness-2.54.0 \
  /nix/store/4j67vasdgiqxa80g81ni3vfwy0j05xhg-oterm-0.26.0 \
  /nix/store/xavx8y7yr7b8c6p1nlbkrnj5rba7p8s3-lasuite-docs-6.0.4-dist \
  /nix/store/6bzlijj3011k2k598yk8r1ra5p4xmrsy-python3.13-pydantic-ai-slim-2.54.0 \
  /nix/store/5ax1xhscvkfs5v2r62zm1q6gssrjmcj9-python3.14-pydantic-ai-harness-2.54.0-dist \
  /nix/store/ylx60l6ljy17h39dnwyvz3gr9hc23m1f-adscan-13.2.0-dist \
  /nix/store/bfdm6690ab3p602z2z4y4214qpw9qfhz-python3.14-genai-prices-0.2.3 \
  /nix/store/h2aqbwmsz8mmi1bddclys6c613dnbns7-python3.14-pydantic-ai-slim-2.54.0 \
  /nix/store/chynh8v87jm7h1a0sgagymgwrczxy8id-python3.13-genai-prices-0.2.3-dist \
  /nix/store/13k07nk3x2bb9b1rppkpi8wnmppqn7x5-python3.14-genai-prices-0.2.3-dist \
  /nix/store/0ffqrhhcr96sxfvs3dqnjr4f7kid3vkl-adscan-13.2.0 \
  /nix/store/qsl3irbxl1g1pm45g92q2ssqwbrfl75p-oterm-0.26.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fqcm8fhjl495k522i6sfx0sd0lh9g0hq-python3.13-pydantic-ai-harness-2.54.0-dist \
  /nix/store/7nvj108mh2kyr16yy5fvnbqh2gn3lyba-python3.13-pydantic-ai-slim-2.54.0-dist \
  /nix/store/d5ikmnrck4v92dpx7b1yfs0ag2f53saj-oterm-0.26.0-dist \
  /nix/store/pzwkssrw76vaj7cs1ylnndn22iqwvzfl-oterm-0.26.0 \
  /nix/store/9fx5m8y8a8rf637pan74mfwag99km7if-python3.14-genai-prices-0.2.3-dist \
  /nix/store/7q7ffzb0brfa5cj60av4kwzsq5ai7jzp-python3.13-genai-prices-0.2.3-dist \
  /nix/store/c046gxpli3kq3zdil7djn4hff6cqla5n-python3.14-pydantic-ai-slim-2.54.0-dist \
  /nix/store/9c4sha98m6dhp2inzhhqmzrvr9sfby24-python3.13-genai-prices-0.2.3 \
  /nix/store/b12971qjal7qc207r76dw975lcizh206-python3.13-pydantic-ai-harness-2.54.0 \
  /nix/store/jwdv6yq45vq37r63qm9psviv6mna3dag-python3.14-pydantic-ai-harness-2.54.0-dist \
  /nix/store/9fsvwj0x0fnfrvyssir2cwlh2zw4h07l-python3.14-genai-prices-0.2.3 \
  /nix/store/c56vs42j2r020r24wgzs9gavph0406b1-python3.13-pydantic-ai-slim-2.54.0 \
  /nix/store/h5r60cqfyk3xyrdm8d8l9aiqg06ii5rc-python3.14-pydantic-ai-harness-2.54.0 \
  /nix/store/lig3qnlni9sigj5v4aya5fis8225cjay-python3.14-pydantic-ai-slim-2.54.0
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
- lasuite-docs
- adscan

---
### `aarch64-linux`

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
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- oterm
- python313Packages.genai-prices
- python313Packages.pydantic-ai-harness
- python313Packages.pydantic-ai-slim
- python314Packages.genai-prices
- python314Packages.pydantic-ai-harness
- python314Packages.pydantic-ai-slim
