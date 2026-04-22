From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.90.0 -> 2.91.0
Date: Wed, 22 Apr 2026 21:30:43 +0000
Message-ID: <512533.c4300090766@nixpkgs.nixlore.dev>
In-Reply-To: <512533@nixpkgs.nixlore.dev>
References: <512533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512533#issuecomment-4300090766
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512533  -a gh.passthru.tests`
Commit: [`e13ba8eaf22ff3abc78b3c379cc88ad0fdbdc077`](https://github.com/NixOS/nixpkgs/commit/e13ba8eaf22ff3abc78b3c379cc88ad0fdbdc077) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e13ba8eaf22ff3abc78b3c379cc88ad0fdbdc077..pull/512533/head))
Merge: [`4797b2747c2a395cc8db6af26a5977f007bdbe99`](https://github.com/NixOS/nixpkgs/commit/4797b2747c2a395cc8db6af26a5977f007bdbe99)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24803308596

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512533-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7r8l7mhshnv5yr5bzd64n3j6jfdl5g22-gh-contribs-0.10.1 \
  /nix/store/iww269ghf6290l1k0y8fw2xqh1wfpq9n-gh-f-1.9.0 \
  /nix/store/8qfvivbjldqfkkzxms9kbf00wa9fp2a2-gh-notify-0-unstable-2024-08-01 \
  /nix/store/2k2dbp9jjvwk4wl2n6jl34ycm1j0js60-gh-signoff-0.2.1 \
  /nix/store/ak41fqdlgynk1awfrkdrrwvi5v5j90sk-gh-2.91.0 \
  /nix/store/wsrxaax1gcwx938387b44vaqa18l396r-gh-2.91.0-test-version \
  /nix/store/bgj7bs3n8xz0gn888sxj9hfgqsgv3n4q-gitfetch-1.3.3 \
  /nix/store/yqfwq8p0x2s7j6b0javns1szk2s1nqgw-gitfetch-1.3.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512533-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/32bmxy5l0prq932fjcac1aic11dswb95-gh-2.91.0 \
  /nix/store/1bv7b4yj0ixaln0d0wz0i6x3ys9ln0l1-gh-contribs-0.10.1 \
  /nix/store/fr1krsskzyv0kgna1jj1y6m8cv72zkxx-gh-f-1.9.0 \
  /nix/store/w9pvq0g21s5ly2m3a5lg14yyjydlh3rg-gh-notify-0-unstable-2024-08-01 \
  /nix/store/ki8ypb66qgy8bfcy2nmp4axqhnwjxnar-gh-signoff-0.2.1 \
  /nix/store/63ddnjyl9pm8bp2b4wib5afh579a0ibp-gh-2.91.0-test-version \
  /nix/store/a4kl4ffgsrh1pnaysxwl9wc6ysm0iahr-gitfetch-1.3.3 \
  /nix/store/4xr0a0p4s7i0534yn40pkpmv4adb8pw0-gitfetch-1.3.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512533-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l55dmg6wr10lyn3hj8wwlkgjknkla3zd-gh-contribs-0.10.1 \
  /nix/store/zz5xhwnnmxsd4741dvwpydl1g46r7r87-gh-f-1.9.0 \
  /nix/store/jmygnaia84bfs10cpsv8dzqzv7gliba0-gh-notify-0-unstable-2024-08-01 \
  /nix/store/lfp21s7z5yf425z9cmgpah38xc6g3lvx-gh-signoff-0.2.1 \
  /nix/store/vglhs3fca2zcbhwqkhqgh7f43zzsp4yx-gh-2.91.0 \
  /nix/store/k3i5d5jj5k07wjiqvqyz32395jzywvkq-gh-2.91.0-test-version \
  /nix/store/77w14bdrhf2hbi28ih1lkzhv2yqys9p9-gitfetch-1.3.3 \
  /nix/store/g4f65g11gbv6ahx01jv3xpwnb0cavd4i-gitfetch-1.3.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512533-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y8yf0bazf3qm98526m5cl6pcm6b4p4gn-gh-2.91.0 \
  /nix/store/zsh7acwyq85bybkxzhfn0ij1sb30s7d8-gh-contribs-0.10.1 \
  /nix/store/vaxbfbszrmwagrlmhhk0kq9421032dp8-gh-f-1.9.0 \
  /nix/store/hrr93z965nwqmniq1aica850sq02fd42-gh-notify-0-unstable-2024-08-01 \
  /nix/store/knaqvhajck1730qkgqlamrkdcjpk6vhh-gh-signoff-0.2.1 \
  /nix/store/da5dhsqfr06i44wqsg6q9gcdvp4z23wp-gh-2.91.0-test-version \
  /nix/store/jvas70r9nlzdihxhfzqfiapdjcskjk1j-gitfetch-1.3.3 \
  /nix/store/jlp127ix002fq29g60b18r9sinjzx2rj-gitfetch-1.3.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gh.passthru.tests.version
- gitfetch
- gitfetch.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gh.passthru.tests.version
- gitfetch
- gitfetch.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gh.passthru.tests.version
- gitfetch
- gitfetch.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gh.passthru.tests.version
- gitfetch
- gitfetch.dist
