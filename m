From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii,gancio,redisinsight: fix missing npm
Date: Sat, 18 Apr 2026 23:24:36 +0000
Message-ID: <511233.c4274762807@nixpkgs.nixlore.dev>
In-Reply-To: <511233@nixpkgs.nixlore.dev>
References: <511233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511233#issuecomment-4274762807
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511233`
Commit: [`5fcf3ad7e06f71362dfd8a8c5bfaf208dd12e04f`](https://github.com/NixOS/nixpkgs/commit/5fcf3ad7e06f71362dfd8a8c5bfaf208dd12e04f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5fcf3ad7e06f71362dfd8a8c5bfaf208dd12e04f..pull/511233/head))
Merge: [`a0e5485cd4ebcc46cac208cc57abddddfb7cffc4`](https://github.com/NixOS/nixpkgs/commit/a0e5485cd4ebcc46cac208cc57abddddfb7cffc4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24616087410

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511233-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9cbr9ih2ihghksnzqqvj96qrpnmlfayr-firefly-iii-6.4.22 \
  /nix/store/8sfpvxnxzk0g812mm469ljra2hc9hkdw-gancio-1.28.2 \
  /nix/store/88fdz6xfp2n6g6xjh643mkykhwp8hyg1-redisinsight-2.70.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511233-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vha30rzyis7z1lw36rs3qk93a8l1li8n-firefly-iii-6.4.22 \
  /nix/store/aybmmgwm61gsawc2lx9ciy0dj3vdlp1c-gancio-1.28.2 \
  /nix/store/qxhldifv7m655lcxi0whdv199fvb0x5k-redisinsight-2.70.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- firefly-iii
- gancio
- redisinsight

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- firefly-iii
- gancio
- redisinsight
