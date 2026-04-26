From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-cli: 0.4.23 -> 0.4.24
Date: Sun, 26 Apr 2026 20:07:20 +0000
Message-ID: <513407.c4322894020@nixpkgs.nixlore.dev>
In-Reply-To: <513407@nixpkgs.nixlore.dev>
References: <513407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513407#issuecomment-4322894020
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513407`
Commit: [`2f5562f43d6b33730b4c25f63c099dacef15018a`](https://github.com/NixOS/nixpkgs/commit/2f5562f43d6b33730b4c25f63c099dacef15018a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f5562f43d6b33730b4c25f63c099dacef15018a..pull/513407/head))
Merge: [`a7288c880713c0928035989723fb55fb0c15bc97`](https://github.com/NixOS/nixpkgs/commit/a7288c880713c0928035989723fb55fb0c15bc97)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24965649324

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513407-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3vg55i1ka5zawkqxqyk94dgr2kw3nbk8-python3.13-langgraph-cli-0.4.24 \
  /nix/store/whjb8b391wmbhpsxsa3i39a9rww5spa2-python3.13-langgraph-cli-0.4.24-dist \
  /nix/store/ymy0xhjkdv7i7wmmmf6lsm8icqlhh1wr-python3.14-langgraph-cli-0.4.24 \
  /nix/store/9vw38pz30aqw1vlg2m61m1k99mq6ck6c-python3.14-langgraph-cli-0.4.24-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513407-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bqipm08a09zg7m6imkpb3ggcrb4w08h3-python3.13-langgraph-cli-0.4.24 \
  /nix/store/5qfib9kswbfsm9bq0mfsvwqvv9drh3wv-python3.13-langgraph-cli-0.4.24-dist \
  /nix/store/57vcg9inqdnw0pm4zdv4sniji04h86p5-python3.14-langgraph-cli-0.4.24 \
  /nix/store/s26ycs38s2zbln4jz508iliv94ygw2qk-python3.14-langgraph-cli-0.4.24-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513407-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9k9p1y6zl21sszryb5g0ryzi9dg0xm23-python3.13-langgraph-cli-0.4.24 \
  /nix/store/chra7lvafkybvwvpab2ahn6d54zk0n1z-python3.13-langgraph-cli-0.4.24-dist \
  /nix/store/hh24qpd9yxs3rawck7ba10sj8x0v1qhl-python3.14-langgraph-cli-0.4.24 \
  /nix/store/f0fnplg1sssf8yxhjl75qmlwak2q6zn8-python3.14-langgraph-cli-0.4.24-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513407-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/llnqm3wyxpb0vhn7m69hi2b1y2ababa8-python3.13-langgraph-cli-0.4.24 \
  /nix/store/l1wm5dzvr7a31vqbn5lp5jy2ynyz43y2-python3.13-langgraph-cli-0.4.24-dist \
  /nix/store/nah2r5bz9jma88854h9llwi58cvr0qqp-python3.14-langgraph-cli-0.4.24 \
  /nix/store/bsxwwcvkqpajnja2mxabna1iri6mrh6m-python3.14-langgraph-cli-0.4.24-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
