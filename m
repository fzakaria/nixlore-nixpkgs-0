From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.83.2 -> 2.85.0
Date: Wed, 14 Jan 2026 21:46:50 +0000
Message-ID: <480147.c3751863157@nixpkgs.nixlore.dev>
In-Reply-To: <480147@nixpkgs.nixlore.dev>
References: <480147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480147#issuecomment-3751863157
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480147`
Commit: [`6cb8d37fc203440c4a8a045b95bc3060353b20f4`](https://github.com/NixOS/nixpkgs/commit/6cb8d37fc203440c4a8a045b95bc3060353b20f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6cb8d37fc203440c4a8a045b95bc3060353b20f4..pull/480147/head))
Merge: [`ab092ad85bfcfc0b2ba0e4c6a1bbe5c8c60cfca6`](https://github.com/NixOS/nixpkgs/commit/ab092ad85bfcfc0b2ba0e4c6a1bbe5c8c60cfca6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21010810900

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480147-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0i8n7wkwr0g4dxjp3aql9gyd2a833vad-gh-contribs-0.10.1 \
  /nix/store/j6xkvr0mj6jbnb2hpvg2zv2bi38rrxkw-gh-f-1.9.0 \
  /nix/store/wpmfrkl4iprrkfldsjvb5vj5a98gb1fb-gh-notify-0-unstable-2024-08-01 \
  /nix/store/xvpj8ip0bfhm1lndll0nlyp9fs4r4kr2-gh-signoff-0.2.1 \
  /nix/store/8wnv20mbq91xmvns912glg18isiqa61b-gh-2.85.0 \
  /nix/store/kvnshq2jrmc6rgzp3wid5ql6vmyaiwh7-gitfetch-1.3.2 \
  /nix/store/n57v5axgpavamf9liwrkgr439grs1j3a-gitfetch-1.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480147-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kdsjr947f0gfd0wp38vhg260kipjh83b-gh-2.85.0 \
  /nix/store/7b5p50gw50n2vyrimp7xhziklqf8qa8b-gh-contribs-0.10.1 \
  /nix/store/idpnq766lj1i27lx85l9w1p7mq4i7zky-gh-f-1.9.0 \
  /nix/store/mlj3rhljlw3aa05k55dgw48j8xqwajdz-gh-notify-0-unstable-2024-08-01 \
  /nix/store/ya30z34ws138c8mdaqn7bz8yiz2hd4kz-gh-signoff-0.2.1 \
  /nix/store/w18f8kgpgh0a2hxl6ki5c7k8z57nrns6-gitfetch-1.3.2 \
  /nix/store/fwh5lr688xwbbq6wg18f1c69pbc8bzn6-gitfetch-1.3.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480147-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h7a3bc19klyx0gg6hvna7khzka8b2shm-gh-contribs-0.10.1 \
  /nix/store/scw3890lxpny4mqxn62a4cwfp749m6r6-gh-f-1.9.0 \
  /nix/store/1wam9jgcycxg49gzaaxc61fhd4vjf0v5-gh-notify-0-unstable-2024-08-01 \
  /nix/store/l7j96hg2kbldmx5rv63p12hldh6vp7z2-gh-signoff-0.2.1 \
  /nix/store/nvjrrspicb1yzdm5jfbr0qr0xfmbaj09-gh-2.85.0 \
  /nix/store/zw34hmmyq24jpmgw600lpk0ld7mwp29n-gitfetch-1.3.2 \
  /nix/store/klhk2lzrrii7ia3rf7rmkxsd5c8l1vkp-gitfetch-1.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480147-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/scxkdncvr9i5dd900qir993bvg9zlk4i-gh-2.85.0 \
  /nix/store/bvamwpsb6clkgv549qfhhra72iv1f2jp-gh-contribs-0.10.1 \
  /nix/store/zawjygg1zgikdhm7zjyvariwmdl8077q-gh-f-1.9.0 \
  /nix/store/ny8x3rnvmvldc2whlhhc7jpydfy59iwk-gh-notify-0-unstable-2024-08-01 \
  /nix/store/1fwvcmxv7vzafmkkr5p30l01lwdbzd97-gh-signoff-0.2.1 \
  /nix/store/l5g97ggzz6200wmkckm50xa7w0cvqj8m-gitfetch-1.3.2 \
  /nix/store/dm2z49674dlc21vyjf80yn0yidvm3qp0-gitfetch-1.3.2-dist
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
