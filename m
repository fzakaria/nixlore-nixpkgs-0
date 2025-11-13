From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.83.0 -> 2.83.1
Date: Thu, 13 Nov 2025 22:02:30 +0000
Message-ID: <461360.c3529888774@nixpkgs.nixlore.dev>
In-Reply-To: <461360@nixpkgs.nixlore.dev>
References: <461360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461360#issuecomment-3529888774
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461360`
Commit: [`ae159d49b652018b2bfc5bd4a8aa5e4640647f4d`](https://github.com/NixOS/nixpkgs/commit/ae159d49b652018b2bfc5bd4a8aa5e4640647f4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae159d49b652018b2bfc5bd4a8aa5e4640647f4d..pull/461360/head))
Merge: [`9bf91df4d96410d5379025afc73ab8fb4eed7349`](https://github.com/NixOS/nixpkgs/commit/9bf91df4d96410d5379025afc73ab8fb4eed7349)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19346906594

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461360-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hqpzgabw0398hjrvxbni919jjpka5dpz-gh-contribs-0.10.1 \
  /nix/store/imkhm9095wi1smi4xza5rirfdzv9ppnd-gh-f-1.9.0 \
  /nix/store/d45a4r7rg7f9gkzigzy3i4vh7sharjpy-gh-notify-0-unstable-2024-08-01 \
  /nix/store/jz8car86cs4qfma5nh8ihlry7cw763v2-gh-signoff-0.2.1 \
  /nix/store/drnv6j70ajhvznb70wcclz6z008shgy7-gh-2.83.1 \
  /nix/store/wrcy6vzc11i70xvgvsf8mmjyn9zrf11b-gitfetch-1.3.2 \
  /nix/store/myxvsq2abq5g8hj70zg8vr74azqssvsk-gitfetch-1.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461360-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/grwha189jl1dvmmvfwaw90zs2d2dcdly-gh-2.83.1 \
  /nix/store/dp4pb60my8x9vgwpp0q46ri5rcy842s1-gh-contribs-0.10.1 \
  /nix/store/5ryfsf7pamc38gs3gacb3pyq1f6hg419-gh-f-1.9.0 \
  /nix/store/y9jivx5lasgndya78jlgsrklws8nwh6a-gh-notify-0-unstable-2024-08-01 \
  /nix/store/idm9gpxwq93gr05k50d8gj0liy2gjpz2-gh-signoff-0.2.1 \
  /nix/store/raw0swfgmvjh51y71vrqhrinik0yknhi-gitfetch-1.3.2 \
  /nix/store/c4gzzmcbsdvdl3qykjr7a3zawd8avcv9-gitfetch-1.3.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461360-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l24icy37y0mlysgvyvg04gg2mb3z41dm-gh-contribs-0.10.1 \
  /nix/store/7yi90p16lha0xxfv5ary6bfzqzds1hiy-gh-f-1.9.0 \
  /nix/store/jjbf9xiab7r43lh60ww1bv4sl7v5w3ns-gh-notify-0-unstable-2024-08-01 \
  /nix/store/cysa9g75mnn8g6anfpygcw8x7ry7i19v-gh-signoff-0.2.1 \
  /nix/store/60qy6ihaiw4i43f990v7z030ds5a2ijn-gh-2.83.1 \
  /nix/store/gimwmz8kznynrpz74s6qxfnpvrd2bvak-gitfetch-1.3.2 \
  /nix/store/c4ph2cg5by3c35bkd5d5zskal6fnxqw5-gitfetch-1.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461360-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a7vh9gssj4q3dk2kji4vq1m6hwxw7bgj-gh-2.83.1 \
  /nix/store/shm278c2yfcaxsxjwqxz7kcn330fmsd9-gh-contribs-0.10.1 \
  /nix/store/gi5bgikjwifdp5fpsy0lzryjpiyx72jz-gh-f-1.9.0 \
  /nix/store/qpbzdmrizl8w8k9dx6qasl5b6x1nv6hp-gh-notify-0-unstable-2024-08-01 \
  /nix/store/whfzqk48985q00ykc7yy00cbqjw4pxnv-gh-signoff-0.2.1 \
  /nix/store/z4wbazffqpvk2lsz3xdc5pbgb59f712r-gitfetch-1.3.2 \
  /nix/store/qxprb8ci2scx1fyclh3kzghg6agz6dkc-gitfetch-1.3.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist
