From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fizz: 2026.07.27.00 -> 2026.11.23.00
Date: Fri, 23 Oct 2026 08:30:14 +0000
Message-ID: <554799.c6360818897@nixpkgs.nixlore.dev>
In-Reply-To: <554799@nixpkgs.nixlore.dev>
References: <554799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554799#issuecomment-6360818897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554799`
Commit: [`5ddb3b9d8b64badec293d4af6a9af6e2330aad27`](https://github.com/NixOS/nixpkgs/commit/5ddb3b9d8b64badec293d4af6a9af6e2330aad27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ddb3b9d8b64badec293d4af6a9af6e2330aad27..pull/554799/head))
Merge: [`c02a215ffc64794a82f76404417fcd76bb957d22`](https://github.com/NixOS/nixpkgs/commit/c02a215ffc64794a82f76404417fcd76bb957d22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39921121784/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gcrrfq6zxcrirqzw90xgxdm3kghimhzc-mvfst-2026.07.27.00-dev \
  /nix/store/zxi4zs4km4anprcf4zihhcsvjf43gha6-fizz-2026.10.19.00-bin \
  /nix/store/9yia7nbqjkppa8bvbjzbnbc9gzl8wb4m-fizz-2026.10.19.00 \
  /nix/store/b8c11is9aw83s66whjjklq708v6xqd7x-mvfst-2026.07.27.00 \
  /nix/store/b6lvb2xp88wdjvg4ax7jiwq9zdy8h71d-fizz-2026.10.19.00-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wvawj3y6752dfkz86ifdgw6s22l03vxv-wangle-2026.07.27.00 \
  /nix/store/pim1gr0jjm5b9zvzr8dqb2m7jnfd0655-fizz-2026.10.19.00-bin \
  /nix/store/wha3pvj6ad8zdbiiv93s167h3hj8dg0m-mvfst-2026.07.27.00 \
  /nix/store/0xa5555l4ck9jr3llpfps2c6bjx6wknr-fizz-2026.10.19.00 \
  /nix/store/rxn6xlpm1kd7516yald7hg8djpa7n2dm-mvfst-2026.07.27.00-dev \
  /nix/store/xlhp5w4qgxq0cyp2vp7vxshgm7v5l2dx-wangle-2026.07.27.00-dev \
  /nix/store/4wdakylrvwxijngs4a3bmvw4g9bkgc7g-fizz-2026.10.19.00-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j5iqggy1kng15x51wz4f2fvqv3pr4yci-wangle-2026.07.27.00-dev \
  /nix/store/954wmjsj4nb6g0y6bhl1bivwh98w59g0-fizz-2026.10.19.00-bin \
  /nix/store/zdw0b96myj7qymyg6i6pqcnjqbzj2xri-mvfst-2026.07.27.00 \
  /nix/store/y0mlph4d88cddy2w4h6964ks6dqp3cpv-mvfst-2026.07.27.00-dev \
  /nix/store/jh4b677l9vg8bxp40gn4jyjk70mf5c1l-fizz-2026.10.19.00-dev \
  /nix/store/1wz99sspsz8br917h9i3pwwcp8sszqmd-fizz-2026.10.19.00 \
  /nix/store/i5mq11yjqksjnb1f2a723marg5ya883w-wangle-2026.07.27.00
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- edencommon
- fb303
- fbthrift
- rs-git-fsmonitor
- wangle
- watchman
- python314Packages.pywatchman
- python313Packages.pywatchman

  :white_check_mark: 2 packages built:

- fizz
- mvfst

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- edencommon
- fb303
- fbthrift
- rs-git-fsmonitor
- watchman
- python313Packages.pywatchman
- python314Packages.pywatchman

  :white_check_mark: 3 packages built:

- fizz
- mvfst
- wangle

---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- edencommon
- fb303
- fbthrift
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- watchman

  :white_check_mark: 3 packages built:

- fizz
- mvfst
- wangle
