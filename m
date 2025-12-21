From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvchecker: 2.19 -> 2.20
Date: Sun, 21 Dec 2025 14:21:04 +0000
Message-ID: <472951.c3678836344@nixpkgs.nixlore.dev>
In-Reply-To: <472951@nixpkgs.nixlore.dev>
References: <472951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472951#issuecomment-3678836344
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472951`
Commit: [`fcae5d9d9de3a21f29652d53ffad28986f283f04`](https://github.com/NixOS/nixpkgs/commit/fcae5d9d9de3a21f29652d53ffad28986f283f04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcae5d9d9de3a21f29652d53ffad28986f283f04..pull/472951/head))
Merge: [`c03fdf9d5981b4f1b33bbd500cf1b3a900717f4f`](https://github.com/NixOS/nixpkgs/commit/c03fdf9d5981b4f1b33bbd500cf1b3a900717f4f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20411028028

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472951-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1nfg5b965l654nx1h4mmg8z5svxg8k8z-nvfetcher-0.7.0.0 \
  /nix/store/a557bwxvzz4283rfyqgdn7f3khkgai2z-nvfetcher-0.7.0.0-doc \
  /nix/store/01lkr39ndbzzblknqcrl2hvxm82jw45v-python3.13-nvchecker-2.20 \
  /nix/store/2qv1fvxci15pbly44dkqnqqm1fjrlli7-python3.13-nvchecker-2.20-dist \
  /nix/store/baszxgjgd8b3w3gh75xlhqx86vlhbrw1-nvfetcher-0.7.0.0 \
  /nix/store/wgbsk9lsn6zykng4vz6wd7lx5dbaychk-python3.12-nvchecker-2.20 \
  /nix/store/f24j5wwqr5lxnnyjdh068h6bf3lqfmrb-python3.12-nvchecker-2.20-dist \
  /nix/store/gprg4s14b1x6a4bj40dym672kln1y1dk-python3.13-nvchecker-2.20 \
  /nix/store/bijafvq49frc0njcvdz97h0g0vc8l40w-python3.13-nvchecker-2.20-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472951-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7x6a8xqhh2m86kvk9g75msvg21pjnliv-nvfetcher-0.7.0.0 \
  /nix/store/3ysm1sc3zgf6pcqr144bm51j6k03lcqd-nvfetcher-0.7.0.0-doc \
  /nix/store/789zl813vxr277nj9ryrpkxjp7gqn69y-python3.13-nvchecker-2.20 \
  /nix/store/iz35f4yg7mkqp96s8llhk3y5fqinlz2x-python3.13-nvchecker-2.20-dist \
  /nix/store/ghpqcf6hy6kmb43lwd6vr54idmbkm26c-nvfetcher-0.7.0.0 \
  /nix/store/8wv2sfxq7cvhky4rqp7xiksfj328yirz-python3.12-nvchecker-2.20 \
  /nix/store/yzq3925wh5mn7bc47yqmrppk42bjiyhs-python3.12-nvchecker-2.20-dist \
  /nix/store/x8n6nrm06y930xjmxhsqbid4yfx3p6zi-python3.13-nvchecker-2.20 \
  /nix/store/qwsybjlby5zdwgdm2125m277w7wd2wxa-python3.13-nvchecker-2.20-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472951-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vwyf3w02hf7kxnx26bjifgbrdri81yr9-nvfetcher-0.7.0.0 \
  /nix/store/prj7am88iqkfn80y5vabb0ixiv548xi7-nvfetcher-0.7.0.0-doc \
  /nix/store/lc9yc657fhxrizm8sf5ys452kl68xxpp-python3.13-nvchecker-2.20 \
  /nix/store/c5nn5pzgchk6ndx97p1sqmf5g91bd2p3-python3.13-nvchecker-2.20-dist \
  /nix/store/4n31xcg70nm82qv61l8qyjgp598njshk-nvfetcher-0.7.0.0 \
  /nix/store/53g3i2h0n0myhn44p0sd0r7hic3gzfk3-python3.12-nvchecker-2.20 \
  /nix/store/fm2rnsbz1dip062i8d4fdc4yg7gb6dp0-python3.12-nvchecker-2.20-dist \
  /nix/store/wbwjwiyd41dd5cpfnb57wrgkpb69aykx-python3.13-nvchecker-2.20 \
  /nix/store/hcg8r470w2f6l0qhz850dxx5zpkw0rlp-python3.13-nvchecker-2.20-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472951-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dnwxrkm3wdqi50jbc5iy9r7agb29i4b3-nvfetcher-0.7.0.0 \
  /nix/store/09540841cw8gz4kvax2ncvq1v9dfrzhb-nvfetcher-0.7.0.0-doc \
  /nix/store/9h6j3rj8mzs47ara9c0mvkahw4maj109-python3.13-nvchecker-2.20 \
  /nix/store/nv3b8k74481885z8f8kaiv74s4mg7v4d-python3.13-nvchecker-2.20-dist \
  /nix/store/5zwjq1vgkh5dvaqic1dlhjxdqxxgcghm-nvfetcher-0.7.0.0 \
  /nix/store/xq7vsl0snpd04p6zna10afns0h959z5j-python3.12-nvchecker-2.20 \
  /nix/store/5csvk9y166a8c335vzrnyac92fb1yjwn-python3.12-nvchecker-2.20-dist \
  /nix/store/7kdws3dqmfzl0caq7cg1zwx33rhk5d8d-python3.13-nvchecker-2.20 \
  /nix/store/6fmv5q1m3iqkqig26i57z29aqaxxw23a-python3.13-nvchecker-2.20-dist
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nvchecker
- nvchecker.dist
- nvfetcher
- python312Packages.nvchecker
- python312Packages.nvchecker.dist
- python313Packages.nvchecker
- python313Packages.nvchecker.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nvchecker
- nvchecker.dist
- nvfetcher
- python312Packages.nvchecker
- python312Packages.nvchecker.dist
- python313Packages.nvchecker
- python313Packages.nvchecker.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nvchecker
- nvchecker.dist
- nvfetcher
- python312Packages.nvchecker
- python312Packages.nvchecker.dist
- python313Packages.nvchecker
- python313Packages.nvchecker.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nvchecker
- nvchecker.dist
- nvfetcher
- python312Packages.nvchecker
- python312Packages.nvchecker.dist
- python313Packages.nvchecker
- python313Packages.nvchecker.dist
