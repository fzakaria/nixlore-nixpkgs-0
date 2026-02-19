From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 145.0.7632.75/76 -> 145.0.7632.109/110
Date: Thu, 19 Feb 2026 00:10:30 +0000
Message-ID: <491909.c3923936447@nixpkgs.nixlore.dev>
In-Reply-To: <491909@nixpkgs.nixlore.dev>
References: <491909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491909#issuecomment-3923936447
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491909`
Commit: [`25c7958b316bcc6a534f8605aa264fbe352a3420`](https://github.com/NixOS/nixpkgs/commit/25c7958b316bcc6a534f8605aa264fbe352a3420) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25c7958b316bcc6a534f8605aa264fbe352a3420..pull/491909/head))
Merge: [`6bc7264aace0dcb22c19686a3b3d111eb51992b7`](https://github.com/NixOS/nixpkgs/commit/6bc7264aace0dcb22c19686a3b3d111eb51992b7)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22162804350

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491909-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9jdpd8xq1yzhajjn1hr4nhqckc1raqm0-google-chrome-145.0.7632.109 \
  /nix/store/pggmdfai5ar9giwns580zznk041nmsld-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-491909-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wqvxnji2ykpghzrpcz6178g4wr62ckdz-google-chrome-145.0.7632.110 \
  /nix/store/wbykfmymm3ym8fx09vizajxxw4ix9f76-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-491909-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lyna6zqxkixzy88jvrsvcsb2gzs4q8w1-google-chrome-145.0.7632.110 \
  /nix/store/l2fljw1mjlrc1jkhcxxmvridigj11br9-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
