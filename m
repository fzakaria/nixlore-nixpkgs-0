From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: move to by-name and refactor
Date: Tue, 10 Mar 2026 17:39:05 +0000
Message-ID: <470920.c4033268407@nixpkgs.nixlore.dev>
In-Reply-To: <470920@nixpkgs.nixlore.dev>
References: <470920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470920#issuecomment-4033268407
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470920`
Commit: [`3842b7dac48154a8b9f797af2ef99cf3ea702877`](https://github.com/NixOS/nixpkgs/commit/3842b7dac48154a8b9f797af2ef99cf3ea702877) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3842b7dac48154a8b9f797af2ef99cf3ea702877..pull/470920/head))
Merge: [`5c6c2f64e5e0297d917340613583ce44bee2b3f7`](https://github.com/NixOS/nixpkgs/commit/5c6c2f64e5e0297d917340613583ce44bee2b3f7)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/22915622267

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470920-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/r6pxg2ys03rlwgqdqpcn5za8l2iffm33-guitarix-0.47.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470920-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/wgha3lwjmj6fshqwg37cv3h0iwvi5fq3-guitarix-0.47.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- guitarix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- guitarix
