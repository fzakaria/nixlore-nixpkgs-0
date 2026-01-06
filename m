From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.langchain-{community,experimental,mongodb}: fixes
Date: Tue, 06 Jan 2026 00:26:21 +0000
Message-ID: <476504.c3712571908@nixpkgs.nixlore.dev>
In-Reply-To: <476504@nixpkgs.nixlore.dev>
References: <476504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476504#issuecomment-3712571908
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476504`
Commit: [`24fa97f9764c4d22f89911d5d63308a530cc242d`](https://github.com/NixOS/nixpkgs/commit/24fa97f9764c4d22f89911d5d63308a530cc242d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24fa97f9764c4d22f89911d5d63308a530cc242d..pull/476504/head))
Merge: [`018e7ae52ec42d136313783352084ed9f8a674fe`](https://github.com/NixOS/nixpkgs/commit/018e7ae52ec42d136313783352084ed9f8a674fe)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20732968513

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476504-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pf873h40fc9m1mmyqwsd7wvjpdqg39x3-open-webui-0.6.43 \
  /nix/store/3zmbdwv6jhs6pdk2nanyfxp64y90xw83-open-webui-0.6.43-dist \
  /nix/store/wgp3r5l3fi85f98s4icx91gjm3v7lrdf-python3.13-langchain-community-0.4.1 \
  /nix/store/7ff5p4a5y4c62ms46g0bnnpi81ki192i-python3.13-langchain-community-0.4.1-dist \
  /nix/store/am8i2zmw22sq9lm3z1jn8miahyvhb559-python3.13-langchain-experimental-0.4.1 \
  /nix/store/mzm9xdzwwbwwk0sn36b50h36z27hz9gh-python3.13-langchain-experimental-0.4.1-dist \
  /nix/store/zb6swbji6mpiam48px19m7f59hnj27bs-python3.13-langchain-mongodb-0.9.0 \
  /nix/store/brsid057d00vmnxfq2r2lqqfwdg298bb-python3.13-langchain-mongodb-0.9.0-dist \
  /nix/store/r4bg9xky72hpkc4041w9jc32s37fkhfj-python3.13-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/21pw7wdfp109b679lx2b67iv2md3vjy8-python3.13-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/p2h5hb97vlnmw3r0nmkbgf8jw9i9rhm6-python3.13-langgraph-store-mongodb-0.1.1 \
  /nix/store/yrdpszmhra46m4pcxp6p05f26jj10phl-python3.13-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/8nrbcf4vkvhapz69h0k0scxqfi6sxhcz-python3.14-langchain-community-0.4.1 \
  /nix/store/8nlmhnnm0w74gz4ibbxxsqx0r3xkz1m6-python3.14-langchain-community-0.4.1-dist \
  /nix/store/jd70dnbw405d277fbpylg1l4p9g88v9c-python3.14-langchain-experimental-0.4.1 \
  /nix/store/61dqlmcdvsj2mk4m458lsak06ww7k1mv-python3.14-langchain-experimental-0.4.1-dist \
  /nix/store/1l38q81982m773234qnfkh8b55vli4qi-python3.14-langchain-mongodb-0.9.0 \
  /nix/store/bmn3qv243kqkcnhs0k9jhik0njvhg4w0-python3.14-langchain-mongodb-0.9.0-dist \
  /nix/store/vxi60jd6gzjqz8zgf426zwbrvlb8rcm2-python3.14-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/l1062h5c2z9pryms10qmyipcr3bfdphg-python3.14-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/5wnnpgr8d14yqm1vdvqhfijpjwdssspj-python3.14-langgraph-store-mongodb-0.1.1 \
  /nix/store/bfpj7rzmyk5xhv1h67d3xzl4rmrzfwcj-python3.14-langgraph-store-mongodb-0.1.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476504-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qvams3wsh91069b62qjm8b2ma77z25h3-open-webui-0.6.43 \
  /nix/store/q5h5r1ahd4zkwdqdrdg0js10xjgm4jii-open-webui-0.6.43-dist \
  /nix/store/yf27rja76qw3b1wkmzgbv89v5nv4kia8-python3.13-langchain-community-0.4.1 \
  /nix/store/gk0mwf1r6kwl0kh944w8xp8xz89z073j-python3.13-langchain-community-0.4.1-dist \
  /nix/store/9fdfmjh79gr67dl9558kbj9yzdjc2s49-python3.13-langchain-experimental-0.4.1 \
  /nix/store/41prqqs2vlsbd7mjijqz6apwman9v5kq-python3.13-langchain-experimental-0.4.1-dist \
  /nix/store/v7ij754pr04z7p9yr17fc94xg3ka9a0d-python3.13-langchain-mongodb-0.9.0 \
  /nix/store/j7n5grgbqj9p0bsc4rrlc3iag8651spd-python3.13-langchain-mongodb-0.9.0-dist \
  /nix/store/gpskk47r9dfb0v1zjwiivxr5ywnsnvs7-python3.13-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/i7hndy3hhygh8rwnvzl89b29aqzmva9k-python3.13-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/hqbybjnjndlvpldfgl82rzq24zgnd0nv-python3.13-langgraph-store-mongodb-0.1.1 \
  /nix/store/q2kpxaq2cgk84hsfpb04k5nzibm9rxin-python3.13-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/z39yfpljf2lnvlfj728pj0jax6vxbrqs-python3.14-langchain-community-0.4.1 \
  /nix/store/d2qlbwmj8bs6v07s801df3l14jk7wc3n-python3.14-langchain-community-0.4.1-dist \
  /nix/store/c0p917llcxdfb8m1jvb8cxl53290jmyi-python3.14-langchain-experimental-0.4.1 \
  /nix/store/mv18zwsk7gry5g81s030wgwrjxivp8xi-python3.14-langchain-experimental-0.4.1-dist \
  /nix/store/bziph9ndjip1vw96pgyrcsm9jkiarr4h-python3.14-langchain-mongodb-0.9.0 \
  /nix/store/8pf80717m2j0w91f727s1k8ghr2ccndz-python3.14-langchain-mongodb-0.9.0-dist \
  /nix/store/a1lbiiw6wrxzybfpdszy0v4jmb3qmh5w-python3.14-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/9pxg0wq7d2hhgzfhfcmgahbhysp09z14-python3.14-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/w11gzqzjjz3c20gdkvnqjlx7a2w28yn1-python3.14-langgraph-store-mongodb-0.1.1 \
  /nix/store/4bspcg54lx01x6ag9aac589nc8ri1nqy-python3.14-langgraph-store-mongodb-0.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476504-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1aghp998mm2rlmapxqnfk3547l61fwwr-python3.13-langchain-community-0.4.1 \
  /nix/store/acqkvnvy4lk1yq1fn3w3mw4jd2ai5a9m-python3.13-langchain-community-0.4.1-dist \
  /nix/store/h1pijfpqljxrkhc9fsa8farbw489xqjy-python3.13-langchain-experimental-0.4.1 \
  /nix/store/ygygsrlyswknxqmcbafc4rvaas4lr9cm-python3.13-langchain-experimental-0.4.1-dist \
  /nix/store/zbwc7yhwqidlih27igpnmzs79yfyxgb4-python3.13-langchain-mongodb-0.9.0 \
  /nix/store/kv6nlapziqx0brvkmpm3q7jc8r8nvd3y-python3.13-langchain-mongodb-0.9.0-dist \
  /nix/store/9yi0hr8ywpapj2v2y1s8ja5nvrijgs4s-python3.13-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/py02qwhz328lhrigxs52s90rx8r7hdjd-python3.13-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/l9rj6m4m0q0qgc8qnyifdp75qsd16pxg-python3.13-langgraph-store-mongodb-0.1.1 \
  /nix/store/mlsb5s57b02jv8rapf5cvry4ccxzchaa-python3.13-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/4ld8623cd7989bwkk25n4cz81b3xqd6z-python3.14-langchain-community-0.4.1 \
  /nix/store/jdvvwj8hmkqc3wfrrsadpqv78y49nkj6-python3.14-langchain-community-0.4.1-dist \
  /nix/store/yij40rlf3ih2gsbzy2zkp8rgbbnwgdks-python3.14-langchain-experimental-0.4.1 \
  /nix/store/ga85r9c6yicj3sh4l009mlhlig6s8fiq-python3.14-langchain-experimental-0.4.1-dist \
  /nix/store/ky1mba6dfcqlq6567iycvrs4ywhx3rsn-python3.14-langchain-mongodb-0.9.0 \
  /nix/store/p3phfc8s6wc7i9f3lz9k4v9m1fj44i1d-python3.14-langchain-mongodb-0.9.0-dist \
  /nix/store/r9sj8lvi7vw8sf01da9mb7y3min3nfga-python3.14-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/nfdcfi6mdzy64kzcl3d8p00q0504rcb6-python3.14-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/4z81w2fs0pphxia0cz0c6sdcrzi6qwa7-python3.14-langgraph-store-mongodb-0.1.1 \
  /nix/store/w5fk8gr9anf79zghzybzb2izvbz1xzl3-python3.14-langgraph-store-mongodb-0.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- open-webui
- open-webui.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- open-webui
- open-webui.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 20 packages failed to build:

- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 20 packages built:

- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
