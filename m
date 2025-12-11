From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] gh: 2.83.1 -> 2.83.2
Date: Thu, 11 Dec 2025 02:03:59 +0000
Message-ID: <469782.c3639713265@nixpkgs.nixlore.dev>
In-Reply-To: <469782@nixpkgs.nixlore.dev>
References: <469782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469782#issuecomment-3639713265
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469782`
Commit: [`502a71c959dfcde606a9491f857a285edfc5f66e`](https://github.com/NixOS/nixpkgs/commit/502a71c959dfcde606a9491f857a285edfc5f66e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/502a71c959dfcde606a9491f857a285edfc5f66e..pull/469782/head))
Merge: [`78b9bb12e53272ed3cf386ad9acf08c8bdab27e7`](https://github.com/NixOS/nixpkgs/commit/78b9bb12e53272ed3cf386ad9acf08c8bdab27e7)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20119325147

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469782-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0dbgqg4xajk53bld7j43kn1iqf3c6p30-gh-contribs-0.10.1 \
  /nix/store/5gc1fl5rmbknhyv8d7p859d63rkg94rx-gh-f-1.9.0 \
  /nix/store/ij456wp7xwcimg0835v71n52n6r898wi-gh-notify-0-unstable-2024-08-01 \
  /nix/store/494pb070mr7ak0m0v4db0x8fjn5yyfrb-gh-signoff-0.2.1 \
  /nix/store/1ga8sgks3i0iwdl33aazgql8gfsxnqjc-gh-2.83.2 \
  /nix/store/qf1092icdxnb8qxyh4ck6fmvpfzywkfr-gitfetch-1.3.2 \
  /nix/store/hchqyw4gh6xsn2s45bwzzqjfsbdawrl2-gitfetch-1.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469782-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8a3gc9smfgmimvvsgjncij1p3hrkbycq-gh-2.83.2 \
  /nix/store/997pvbhgp6qmipqxqj4l37ddlb7bsmik-gh-contribs-0.10.1 \
  /nix/store/0ajcybbkidqs9j61v1b192k0397wj445-gh-f-1.9.0 \
  /nix/store/xc5g7sw415b0d2ivbamw3qf5z1yqgqfp-gh-notify-0-unstable-2024-08-01 \
  /nix/store/v2l48wv903q2mbpxd3swfx8nczz7bp8n-gh-signoff-0.2.1 \
  /nix/store/n7xcqm25n6q2vc7knyvvhwyjl98zmmq9-gitfetch-1.3.2 \
  /nix/store/ysvix36bwkmrdn72p7jffqxymxnr2d4y-gitfetch-1.3.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469782-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mkapnk4alr8apibc81icrg6zra20vwxb-gh-contribs-0.10.1 \
  /nix/store/mawsz0wdw7kd6hnbrzrkvh8bw87b33hz-gh-f-1.9.0 \
  /nix/store/kixhq1ca7ldfg1ks2kr793j6sgxwxl03-gh-notify-0-unstable-2024-08-01 \
  /nix/store/c1mkslpm1h05gla0qw42gwd0y1vg1cyy-gh-signoff-0.2.1 \
  /nix/store/cc4glclba1gffbxddd8vyyh8k69c145w-gh-2.83.2 \
  /nix/store/fs6r1jlgqhyhsh5alf6l7f3ra01i4j44-gitfetch-1.3.2 \
  /nix/store/yzlqf4zcv4lw2p4bpj9qa3sk2bs8d7bg-gitfetch-1.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469782-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v09g9zh0bwfjrfcq81k167jk8fnaql4x-gh-2.83.2 \
  /nix/store/zx3whbzrk4f01pzp3c0rslqr1lsn404f-gh-contribs-0.10.1 \
  /nix/store/jcg197vlz8xhrzjh847pq4asda8zb1ay-gh-f-1.9.0 \
  /nix/store/yp06pm57d07iaahdl7jwxq5v4si24qcl-gh-notify-0-unstable-2024-08-01 \
  /nix/store/hslqsr00vd20hxmkb51qd8d2mgw0dzwd-gh-signoff-0.2.1 \
  /nix/store/7szn15jknazlmlsyq1rjjf4w9xgbxvlr-gitfetch-1.3.2 \
  /nix/store/mzpxlga46a0gqq3g6h88bnxbkm5lzhmz-gitfetch-1.3.2-dist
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
