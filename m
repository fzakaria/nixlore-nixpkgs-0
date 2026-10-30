From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataclass-wizard: 0.39.1 -> 1.0.0
Date: Fri, 30 Oct 2026 23:02:16 +0000
Message-ID: <538110.c6535329084@nixpkgs.nixlore.dev>
In-Reply-To: <538110@nixpkgs.nixlore.dev>
References: <538110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538110#issuecomment-6535329084
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 538110 --eval local`
Commit: [`c79b92db542b3ffe45887175882910ca38b7026f`](https://github.com/NixOS/nixpkgs/commit/c79b92db542b3ffe45887175882910ca38b7026f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c79b92db542b3ffe45887175882910ca38b7026f..pull/538110/head))
Merge: [`b7cdf40ce59e5af516be1eb3975f79f47b0ac799`](https://github.com/NixOS/nixpkgs/commit/b7cdf40ce59e5af516be1eb3975f79f47b0ac799)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41139301116/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4cmk420ym8py67nv2fqmn87c28cka5yn-python3.14-presenterm-export-0.2.7-dist \
  /nix/store/dy3skdnhi6fyyh2wschc4d48a282yxwc-python3.13-presenterm-export-0.2.7 \
  /nix/store/zynk8mqjh9hjygnnsiyd5wrc2y3zlbdx-python3.14-dataclass-wizard-1.0.0-dist \
  /nix/store/9ky7n9s6n9lw7d2k6klf9pkwm4lagyy5-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/jp4x307h7yhsj57q1dqc8qk1fyk94qcj-python3.13-dataclass-wizard-1.0.0-dist \
  /nix/store/qz73wfjyg5lm7hidrg2d8mf5dj6vv1mr-python3.13-dataclass-wizard-1.0.0 \
  /nix/store/9kgcrg28v2ncz96160igljh64il06pwb-python3.14-dataclass-wizard-1.0.0 \
  /nix/store/yd24i4nyh9bp0nsxcs343s62k1nxn388-python3.14-dataclass-wizard-1.0.0 \
  /nix/store/jm61bp7xcfcl1nchag1di8xiqr9da72h-python3.14-dataclass-wizard-1.0.0-dist \
  /nix/store/s6wybfscipwwnczjl406i4ijvrmyq78c-python3.14-presenterm-export-0.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/42yfajzwyjlsxdbx6a7m2ras7fg7aicb-python3.13-presenterm-export-0.2.7 \
  /nix/store/l4xhb2xidg299iw25zcf1qsfaqh3bmqd-python3.14-presenterm-export-0.2.7 \
  /nix/store/6z5jbgqc3vzw2wfq0c1mi33b7gbhb3nk-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/wjqmp70f27551krjbd8kjk0l3ql6v4j9-python3.13-dataclass-wizard-1.0.0-dist \
  /nix/store/19h8ijxzm1d1n5kxih0irk5a8q7sy2sp-python3.13-dataclass-wizard-1.0.0 \
  /nix/store/0v4jy1rc5z6pq7azs2zy0djn5j9cf5yk-python3.14-dataclass-wizard-1.0.0-dist \
  /nix/store/n5imjwnpvqmxnpm7x4308nn5irf1cayx-python3.14-dataclass-wizard-1.0.0-dist \
  /nix/store/b3r88285jx3bgwrz35x2ki63h3gy3svm-python3.14-dataclass-wizard-1.0.0 \
  /nix/store/5zv9pbsh48jbzfijrwfqdkwap6ww2iz6-python3.14-dataclass-wizard-1.0.0 \
  /nix/store/4a4qgrpjbjfk1bffmymyghkqgp24jrl0-python3.14-presenterm-export-0.2.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/balxgikfajkbgwig4zyx2pr6nhy8rs5h-python3.13-dataclass-wizard-1.0.0-dist \
  /nix/store/wnm6cmvqrk5dgh0z8n6b9wjhdpcxl6ab-python3.13-presenterm-export-0.2.7 \
  /nix/store/4anjm15yczjv2s34fwsg6pgf1n00j7d1-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/y8j8a1h2mbisxb3jjcrmqc3nnh0c6aiq-python3.14-dataclass-wizard-1.0.0-dist \
  /nix/store/99mhd8s9f9zi1n5w9idvw08m7nqypfz0-python3.14-dataclass-wizard-1.0.0 \
  /nix/store/rabh7s4zj0bpaq4692mkmph0lgwjyi0m-python3.14-presenterm-export-0.2.7 \
  /nix/store/4k3rg3w9g0wj8ymzx7bry22zfb2xarfm-python3.14-dataclass-wizard-1.0.0-dist \
  /nix/store/g42yx1gnvp9jgy420cpjgzxx2c787361-python3.14-dataclass-wizard-1.0.0 \
  /nix/store/v1ffazzwd56hgr264463p71h8vknqp62-python3.14-presenterm-export-0.2.7-dist \
  /nix/store/pnr0igzrqb00cs4jaar4h6cp6qxgmb1r-python3.13-dataclass-wizard-1.0.0
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.yardstick
- python313Packages.todoist-api-python
- python314Packages.todoist-api-python
- python314Packages.yardstick
- vunnel
- tests.home-assistant-components.todoist

  :white_check_mark: 5 packages built:

- dataclass-wizard
- python313Packages.dataclass-wizard
- python314Packages.dataclass-wizard
- python314Packages.presenterm-export
- python313Packages.presenterm-export

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.todoist-api-python
- python313Packages.yardstick
- python314Packages.todoist-api-python
- python314Packages.yardstick
- vunnel
- tests.home-assistant-components.todoist

  :white_check_mark: 5 packages built:

- dataclass-wizard
- python313Packages.dataclass-wizard
- python314Packages.dataclass-wizard
- python314Packages.presenterm-export
- python313Packages.presenterm-export

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- python313Packages.todoist-api-python
- python313Packages.yardstick
- python314Packages.todoist-api-python
- python314Packages.yardstick
- vunnel

  :white_check_mark: 5 packages built:

- dataclass-wizard
- python313Packages.dataclass-wizard
- python313Packages.presenterm-export
- python314Packages.dataclass-wizard
- python314Packages.presenterm-export
