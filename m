From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmt: 6.6.0 -> 6.7.0
Date: Fri, 23 Oct 2026 16:40:03 +0000
Message-ID: <547271.c6369886524@nixpkgs.nixlore.dev>
In-Reply-To: <547271@nixpkgs.nixlore.dev>
References: <547271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547271#issuecomment-6369886524
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547271`
Commit: [`6ca21d078a01bd05d5177af3036aa528b29d84eb`](https://github.com/NixOS/nixpkgs/commit/6ca21d078a01bd05d5177af3036aa528b29d84eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ca21d078a01bd05d5177af3036aa528b29d84eb..pull/547271/head))
Merge: [`d7fca816dd62370d2c725e6164984e788cb55ad2`](https://github.com/NixOS/nixpkgs/commit/d7fca816dd62370d2c725e6164984e788cb55ad2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39978393494/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j1af5zq74pyc2lllrz5c8lca1jkmnsxl-gmt-6.7.0 \
  /nix/store/agmjf4dv4yvwlxg2ifzwv3zd4kqr3bjx-python3.13-pygmt-0.19.0-dist \
  /nix/store/qdjyqfhm9bnvl1wn6jyvk4v0l4wr5z1y-python3.14-pygmt-0.19.0 \
  /nix/store/sqidgd18b2nd98fn2hhcjrxgy62xj8lv-python3.14-pygmt-0.19.0-dist \
  /nix/store/rawjca9hansh7iyrhcp0pjr79zcsfrvj-python3.13-pygmt-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y1xims0y1hgx8ayq8hmzvqr25w64jcga-python3.14-pygmt-0.19.0-dist \
  /nix/store/97acdiwswpxb8j68gmignfmr1lfwi4qi-python3.14-pygmt-0.19.0 \
  /nix/store/il8b9w180ggvij7rbzy7l47x12hnvykd-python3.13-pygmt-0.19.0 \
  /nix/store/aj7iks7qccl2ayv3jzvpfvp9sac9gdfz-gmt-6.7.0 \
  /nix/store/6cns79m5vqmqh40hx73x0f5gd77hzwq5-python3.13-pygmt-0.19.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rzwnbyix4qgs8dy98mbc9wkvl9ra0skv-python3.14-pygmt-0.19.0 \
  /nix/store/zms11ccnw9hw9gjc7pps1kgrl363g9lj-python3.13-pygmt-0.19.0-dist \
  /nix/store/4a40853dp6ap31giam24xjl638w6wlf4-python3.14-pygmt-0.19.0-dist \
  /nix/store/mky6lmnlj9fbh43isgr9kiq896rhgmi1-python3.13-pygmt-0.19.0 \
  /nix/store/y5zd1bpz64dcmg0vczmxlh2xf7aqzmbd-gmt-6.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gmt
- python314Packages.pygmt
- python313Packages.pygmt

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gmt
- python314Packages.pygmt
- python313Packages.pygmt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- gmt
- python313Packages.pygmt
- python314Packages.pygmt
