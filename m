From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 146.0.7680.164 -> 146.0.7680.177
Date: Tue, 31 Mar 2026 23:40:37 +0000
Message-ID: <505490.c4166385092@nixpkgs.nixlore.dev>
In-Reply-To: <505490@nixpkgs.nixlore.dev>
References: <505490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505490#issuecomment-4166385092
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505490`
Commit: [`26d1718cf7f9ad6fb2f7e95578be8f0f610efa6c`](https://github.com/NixOS/nixpkgs/commit/26d1718cf7f9ad6fb2f7e95578be8f0f610efa6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26d1718cf7f9ad6fb2f7e95578be8f0f610efa6c..pull/505490/head))
Merge: [`6e66c4e7061ceb38053bcd2402fd211680f50529`](https://github.com/NixOS/nixpkgs/commit/6e66c4e7061ceb38053bcd2402fd211680f50529)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23824440395

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505490-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bv43hcc93sv19qzf4vx5g6smhx4i014f-google-chrome-146.0.7680.177 \
  /nix/store/9p1hpsz097xp6z6ch2pbaf23343na33p-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505490-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c711zq19d4n611g8vqbhq863pz90y2m3-google-chrome-146.0.7680.178 \
  /nix/store/av4wnm7j229r076kr4bj1kzbiw67d1ah-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505490-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hk8ckd8nj6rk5jfpjz7lr7dz6wm1dqbp-google-chrome-146.0.7680.178 \
  /nix/store/8ybcbg7pn7fp9szl4q0p3jn2f1yhkmzh-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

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
