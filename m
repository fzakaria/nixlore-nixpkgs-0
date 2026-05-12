From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 148.0.7778.96 -> 148.0.7778.167
Date: Tue, 12 May 2026 21:57:39 +0000
Message-ID: <519555.c4435152114@nixpkgs.nixlore.dev>
In-Reply-To: <519555@nixpkgs.nixlore.dev>
References: <519555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519555#issuecomment-4435152114
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519555`
Commit: [`262452644a96229743c0d02386db04de1bf26ca5`](https://github.com/NixOS/nixpkgs/commit/262452644a96229743c0d02386db04de1bf26ca5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/262452644a96229743c0d02386db04de1bf26ca5..pull/519555/head))
Merge: [`4dd1a7e0d6601abb87adaace5b16044746d74c9e`](https://github.com/NixOS/nixpkgs/commit/4dd1a7e0d6601abb87adaace5b16044746d74c9e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25764309150

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519555-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ljdsl2xfcw4jxirmy5ax5yx3zf64w6dv-google-chrome-148.0.7778.167 \
  /nix/store/d1vpkcrrqm03xksyydhc137yvc82kml7-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519555-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4y12k34j2i82b4hb3dn82nr92wkxkl93-google-chrome-148.0.7778.168 \
  /nix/store/9cfwbr3pmp4dki7ak91wz7ici74xp8w1-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519555-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gcdzq55732k1i40qnixkj7gw14vx4807-google-chrome-148.0.7778.168 \
  /nix/store/4ldi1csjg0kc5cqab2452na9s9sa6b7v-netflix-via-google-chrome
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
