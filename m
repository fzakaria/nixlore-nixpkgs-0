From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.comet-ml: 3.54.2 -> 3.55.0
Date: Thu, 11 Dec 2025 22:35:16 +0000
Message-ID: <469418.c3644077197@nixpkgs.nixlore.dev>
In-Reply-To: <469418@nixpkgs.nixlore.dev>
References: <469418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469418#issuecomment-3644077197
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469418`
Commit: [`35cf329e7b543f8ffd82d9ab6e83f6bac5f31594`](https://github.com/NixOS/nixpkgs/commit/35cf329e7b543f8ffd82d9ab6e83f6bac5f31594) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35cf329e7b543f8ffd82d9ab6e83f6bac5f31594..pull/469418/head))
Merge: [`f24a1e40b1c29faaccc953a1027795fd66a6c268`](https://github.com/NixOS/nixpkgs/commit/f24a1e40b1c29faaccc953a1027795fd66a6c268)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20148939224

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469418-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/awnv344qhli2b6wxvl1z934xwkx3hdmq-python3.12-comet-ml-3.55.0 \
  /nix/store/fgw9brpdb8190h2hpam6ai13khrkjx6k-python3.12-comet-ml-3.55.0-dist \
  /nix/store/iazyc5rc7lmjyjkhcianggvlbjm7b91k-python3.12-cometx-3.1.0 \
  /nix/store/l13axylvhn89r7rh2hjk3k0rq6qqh0zc-python3.12-cometx-3.1.0-dist \
  /nix/store/64sspc328gyazpf0yzsf66w4fbx5bmdj-python3.12-torchtune-0.6.1 \
  /nix/store/3ij49zlsw12ki5jb7phi3a0x1kl53gdv-python3.12-torchtune-0.6.1-dist \
  /nix/store/ln8wrgn4qhn3llh30pq5y1a1gxdasaap-python3.13-comet-ml-3.55.0 \
  /nix/store/zjfynk8y0hsbn6y0705xnrsq02r0rvvi-python3.13-comet-ml-3.55.0-dist \
  /nix/store/w6h7p1x2q4p385b5br255sd9nh2mq1ja-python3.13-cometx-3.1.0 \
  /nix/store/0fh1g6kgrnm2nccp50lpz4gcislfyw3b-python3.13-cometx-3.1.0-dist \
  /nix/store/hyj6r1amn52yy3lsph78xgbn34mszr2q-python3.13-torchtune-0.6.1 \
  /nix/store/ms7lk848nfqv07xfnsjhqgn5swdrlf83-python3.13-torchtune-0.6.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469418-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rl380l86mpbc946qhksx4vkr2ar9as01-python3.12-comet-ml-3.55.0 \
  /nix/store/9m974wml334g3vlmj440czsyl75nf7ah-python3.12-comet-ml-3.55.0-dist \
  /nix/store/979xqlan3ir0l48dyksczz3llp42l1xr-python3.12-cometx-3.1.0 \
  /nix/store/70d7c35bbph8krkjqfq943ih01fpczv3-python3.12-cometx-3.1.0-dist \
  /nix/store/az2r99cjl21799p660slwq1s3yjm5jnq-python3.12-torchtune-0.6.1 \
  /nix/store/lcficm80l41azl00mp0h4nwc4q3p7jb2-python3.12-torchtune-0.6.1-dist \
  /nix/store/yf4g9y1yq3v7j2n6vyasw6lhj896fkpn-python3.13-comet-ml-3.55.0 \
  /nix/store/68cnyb9rrwva6jd94fnmbhzib8v9n1nm-python3.13-comet-ml-3.55.0-dist \
  /nix/store/vz8710xhaymh83x2xmk3gd5i97gcds23-python3.13-cometx-3.1.0 \
  /nix/store/2a899ipx483a8mrsd2x8c5gficx74mpb-python3.13-cometx-3.1.0-dist \
  /nix/store/w7w6vvm0n53yq01jdsr2nbsj9483cbji-python3.13-torchtune-0.6.1 \
  /nix/store/mlyg98qk3cabvixnlr026j27qpgy4xr0-python3.13-torchtune-0.6.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469418-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/75v59xcdznkf6hjr8bglmv69yy9x6lg2-python3.12-comet-ml-3.55.0 \
  /nix/store/3la3kkp61b2qi9i37w5y9gllzd736ixx-python3.12-comet-ml-3.55.0-dist \
  /nix/store/s5skl8nwwar3hvwbkl112icfyxgmbbmv-python3.12-cometx-3.1.0 \
  /nix/store/8fpb73ghgzq99fpiq8j0nj2w1cn4vxyn-python3.12-cometx-3.1.0-dist \
  /nix/store/ch0f38nywmsz5x9czs95fw65nfj4hhhk-python3.13-comet-ml-3.55.0 \
  /nix/store/ny4q2a8y3kyvnyb44ch2drkl23phz942-python3.13-comet-ml-3.55.0-dist \
  /nix/store/kf2xx0fy4ypah0c8kc1x5az8rgcxggvg-python3.13-cometx-3.1.0 \
  /nix/store/zjr54h3bc9gr9sfppwxwic70zprnj602-python3.13-cometx-3.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469418-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m7v0zw4bs25aygfwm4vzpb25fy6l9pgd-python3.12-comet-ml-3.55.0 \
  /nix/store/15zi3vkypr6jp2x32yyw1yi5c5nr8z8r-python3.12-comet-ml-3.55.0-dist \
  /nix/store/bamm99dh0w36xx1pdnfajz40k7zjcfhs-python3.12-cometx-3.1.0 \
  /nix/store/rpz2nllacxxvjh9z45r97apd6lz1048i-python3.12-cometx-3.1.0-dist \
  /nix/store/lw7cdy0rmnhdbxzxrh6j1z0bp9czbk3w-python3.13-comet-ml-3.55.0 \
  /nix/store/4b1as5v367c2jk7xxynwrd5an1ih65cx-python3.13-comet-ml-3.55.0-dist \
  /nix/store/b332ms6g6ryi602gsdrygs13v7jp35yg-python3.13-cometx-3.1.0 \
  /nix/store/zlm4wmy2zxg1vyxcmglsvbzzzk6cd8i3-python3.13-cometx-3.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.comet-ml
- python312Packages.comet-ml.dist
- python312Packages.cometx
- python312Packages.cometx.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.cometx
- python313Packages.cometx.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.comet-ml
- python312Packages.comet-ml.dist
- python312Packages.cometx
- python312Packages.cometx.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.cometx
- python313Packages.cometx.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python312Packages.comet-ml
- python312Packages.comet-ml.dist
- python312Packages.cometx
- python312Packages.cometx.dist
- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.cometx
- python313Packages.cometx.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python312Packages.comet-ml
- python312Packages.comet-ml.dist
- python312Packages.cometx
- python312Packages.cometx.dist
- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.cometx
- python313Packages.cometx.dist
