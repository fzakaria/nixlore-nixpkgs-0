From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-25.11] gh: 2.83.2 ->2.93.0
Date: Thu, 28 May 2026 00:00:19 +0000
Message-ID: <525068.c4559675355@nixpkgs.nixlore.dev>
In-Reply-To: <525068@nixpkgs.nixlore.dev>
References: <525068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525068#issuecomment-4559675355
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525068`
Commit: [`8ce8853ff1385ca3f7a78b73081f1cbe356cbe47`](https://github.com/NixOS/nixpkgs/commit/8ce8853ff1385ca3f7a78b73081f1cbe356cbe47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ce8853ff1385ca3f7a78b73081f1cbe356cbe47..pull/525068/head))
Merge: [`281e3e4fe2db88eb3d01c824a3b3a56a55c9fa38`](https://github.com/NixOS/nixpkgs/commit/281e3e4fe2db88eb3d01c824a3b3a56a55c9fa38)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26545695869

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525068-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0r24p781xl4w6dp5hbc93cgq25rylmxk-gh-contribs-0.10.1 \
  /nix/store/sk8q4lspafc3y97kydz112b8cpx4vnp5-gh-f-1.9.0 \
  /nix/store/985knk6x1mhzsm4ns3p2djl9f1vvp0ps-gh-notify-0-unstable-2024-08-01 \
  /nix/store/r81yrjwpfqq2g99ggvsmag2mdsg87y0i-gh-signoff-0.2.1 \
  /nix/store/l2rn13j0da7xkancklmrnjwmlb4ck7nn-gh-2.93.0 \
  /nix/store/0p95213riizfs0k6mx4f3xx6p0pw0svz-gitfetch-1.3.2 \
  /nix/store/mxhisdbms3mmdnhkqasb41z079wi9yja-gitfetch-1.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525068-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bm49jj9fg004pzkpw1604s62cy7cm5zn-gh-2.93.0 \
  /nix/store/z10wabmk3jd7fdrqkz3sagk6jilhwi1x-gh-contribs-0.10.1 \
  /nix/store/hzj2qaqg3csy7lgws5b7hmki76pxxsgp-gh-f-1.9.0 \
  /nix/store/dixi0rsk2hmiv63z04w4bhm6mwbcfvm0-gh-notify-0-unstable-2024-08-01 \
  /nix/store/vm3v45br9cmh9f97bl90vfyk2m7a230s-gh-signoff-0.2.1 \
  /nix/store/9lq7g17cg0bkplyizx91ka584n096y8k-gitfetch-1.3.2 \
  /nix/store/hsj7kd2hq1hj714h9c6fafh0mnb6sx49-gitfetch-1.3.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525068-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gsrlyp1l5m5ppv4xawf34vp3jix480l3-gh-contribs-0.10.1 \
  /nix/store/b9w46gc573r2cclxspgqx4a7nizgql36-gh-f-1.9.0 \
  /nix/store/07d047bnyh6bwsk0s6p3bgr0q5pdpvzr-gh-notify-0-unstable-2024-08-01 \
  /nix/store/5lnqxv6v511fhr91869kyvmlxbdjwrqj-gh-signoff-0.2.1 \
  /nix/store/p2irvcrd9nryw8glibbj83i3mrl5702v-gh-2.93.0 \
  /nix/store/bkw9hpp0i6xvnah2f9h2pjw5xcqvr5yg-gitfetch-1.3.2 \
  /nix/store/q7wfdpdfjs3y9sfdqyl4c4776vwp4k3n-gitfetch-1.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525068-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5bsr4im5c3k67dysi2va1vac5w9sm4qv-gh-2.93.0 \
  /nix/store/xlv24a8knj905jgbhpnhdd90yjfwlj5z-gh-contribs-0.10.1 \
  /nix/store/xy27xd7f78bqnmd1cksl1hci6gcwwz1a-gh-f-1.9.0 \
  /nix/store/0xwx08wjhmrs99d3p3qyqjzyagpxphb0-gh-notify-0-unstable-2024-08-01 \
  /nix/store/d9h69zmc5mff73p7hbnfrv5x8xcp93a7-gh-signoff-0.2.1 \
  /nix/store/81lxjihxx8zy5mcmgrx3m486gbb4lcqx-gitfetch-1.3.2 \
  /nix/store/whzrsmwrjvcmpzrh2vxdkgi4p648wmvr-gitfetch-1.3.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
