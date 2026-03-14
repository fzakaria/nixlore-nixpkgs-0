From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 146.0.7680.75 -> 146.0.7680.80
Date: Sat, 14 Mar 2026 17:59:02 +0000
Message-ID: <499874.c4060990957@nixpkgs.nixlore.dev>
In-Reply-To: <499874@nixpkgs.nixlore.dev>
References: <499874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499874#issuecomment-4060990957
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499874`
Commit: [`42c1be13b2a5bdff34bedef7329cc84234597aed`](https://github.com/NixOS/nixpkgs/commit/42c1be13b2a5bdff34bedef7329cc84234597aed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42c1be13b2a5bdff34bedef7329cc84234597aed..pull/499874/head))
Merge: [`40206e2f5965e93af18ebba95d0cf703f89320f8`](https://github.com/NixOS/nixpkgs/commit/40206e2f5965e93af18ebba95d0cf703f89320f8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23093202687

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499874-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yz88yyv6a7z1hr8y9xhm18bar4zk8jp3-google-chrome-146.0.7680.80 \
  /nix/store/cz5mrkap1728fw6a35gykllmhs13mlav-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499874-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xh50d53nf01sbbzf2gxwpax77my2ny5f-google-chrome-146.0.7680.80 \
  /nix/store/k76cbk8p02s58dpq31v2cq4hrq9r0g9f-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499874-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3b9086npr44fkb2szm84sy5323qgjjk1-google-chrome-146.0.7680.80 \
  /nix/store/m1ds92jyald45wf5q9q41r731qghwfff-netflix-via-google-chrome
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
