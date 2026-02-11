From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.claude-agent-sdk: 0.1.33 -> 0.1.35
Date: Wed, 11 Feb 2026 21:31:19 +0000
Message-ID: <489458.c3887332265@nixpkgs.nixlore.dev>
In-Reply-To: <489458@nixpkgs.nixlore.dev>
References: <489458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489458#issuecomment-3887332265
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489458`
Commit: [`5ac5166c483414b8d67095d8b5980e1377cce5c7`](https://github.com/NixOS/nixpkgs/commit/5ac5166c483414b8d67095d8b5980e1377cce5c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ac5166c483414b8d67095d8b5980e1377cce5c7..pull/489458/head))
Merge: [`5aef01ecdc28eb5c2b09ea1eeed4a13c7f454029`](https://github.com/NixOS/nixpkgs/commit/5aef01ecdc28eb5c2b09ea1eeed4a13c7f454029)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21922079166

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489458-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7mcyy4f7v14v7mqps9llgszj91x4rdsg-pentestgpt-1.0.0 \
  /nix/store/2ph9xdbnig2i4la8x5xhzb33613vq667-pentestgpt-1.0.0-dist \
  /nix/store/zm4hiad0bm3myi88zwc3bcx5dx59654v-python3.13-claude-agent-sdk-0.1.35 \
  /nix/store/1b5qz7r80vqq9im8wqs4k3l2sfiph1kh-python3.13-claude-agent-sdk-0.1.35-dist \
  /nix/store/1ynhj8vqrnabi1bcrlnykfv2khrqqcsd-python3.14-claude-agent-sdk-0.1.35 \
  /nix/store/2ak8fc6qzw8vmgcym9jzk908ghgc4585-python3.14-claude-agent-sdk-0.1.35-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489458-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i8d5v91a29z6r5gq4mx5vafqpjh6j2i3-pentestgpt-1.0.0 \
  /nix/store/spmjjxq4r3x4k1swz2pi9092x35ismrj-pentestgpt-1.0.0-dist \
  /nix/store/fy80w1jyi7bc49vk2pr0yri2navc7rx3-python3.13-claude-agent-sdk-0.1.35 \
  /nix/store/g9qrx6jricwcpcq3nklg71dp5ianqgih-python3.13-claude-agent-sdk-0.1.35-dist \
  /nix/store/yhrb4h9n32k5ysmx01dzfibwmij3qa1x-python3.14-claude-agent-sdk-0.1.35 \
  /nix/store/qa23d9zzlpc3n9yas1sryf8myjvv6xx8-python3.14-claude-agent-sdk-0.1.35-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489458-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/70f99wnny3rp52d4idxq99zqv8lla4wj-python3.13-claude-agent-sdk-0.1.35 \
  /nix/store/shsyisjgg5jb2mwp7via110l7kjq2dg1-python3.13-claude-agent-sdk-0.1.35-dist \
  /nix/store/rrsl1hj2wyppi6i5a46klg730ap89hl2-python3.14-claude-agent-sdk-0.1.35 \
  /nix/store/vy3x7smbjbpj686kj9scnnw3p5al99sn-python3.14-claude-agent-sdk-0.1.35-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489458-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yryndijg3ipyz4qjnk3nxiq4150fpmkf-pentestgpt-1.0.0 \
  /nix/store/8npz7r25sa2hfwjc3xj7k9cil1cixrv5-pentestgpt-1.0.0-dist \
  /nix/store/h6vpb68yap6wv35kkxb94nwy1p1f7mjd-python3.13-claude-agent-sdk-0.1.35 \
  /nix/store/9d6hvl61d2fwd7c99qajqafgy9rgyl6h-python3.13-claude-agent-sdk-0.1.35-dist \
  /nix/store/72fsj1clg8z3l5ch77x03n9dvamxmmqn-python3.14-claude-agent-sdk-0.1.35 \
  /nix/store/jyhvybcjs2rvspfm1vd6rsbaqdh8ly7j-python3.14-claude-agent-sdk-0.1.35-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- pentestgpt
- pentestgpt.dist
- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- pentestgpt
- pentestgpt.dist
- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- pentestgpt
- pentestgpt.dist

  :white_check_mark: 4 packages built:

- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- pentestgpt
- pentestgpt.dist
- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist
