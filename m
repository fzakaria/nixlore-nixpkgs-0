From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 146.0.7680.75 -> 146.0.7680.80
Date: Sat, 14 Mar 2026 20:13:40 +0000
Message-ID: <499905.c4061296599@nixpkgs.nixlore.dev>
In-Reply-To: <499905@nixpkgs.nixlore.dev>
References: <499905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499905#issuecomment-4061296599
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499905`
Commit: [`edb3467186521e434635eec2c33e087416394da3`](https://github.com/NixOS/nixpkgs/commit/edb3467186521e434635eec2c33e087416394da3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edb3467186521e434635eec2c33e087416394da3..pull/499905/head))
Merge: [`080738242248736ffe6e6ba94bb617fb9ab29fcf`](https://github.com/NixOS/nixpkgs/commit/080738242248736ffe6e6ba94bb617fb9ab29fcf)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23095428371

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499905-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q17lrb5hp0zh5i4s71g95fydqfq8kf2v-google-chrome-146.0.7680.80 \
  /nix/store/a3ggicss20c34adnbiq4376n05xf9apc-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499905-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5xsbp2ig6ls9zm1101dpd9z3wckwlxqz-google-chrome-146.0.7680.80 \
  /nix/store/8wfi1hbw8jsgblp811c0jycami1yqhvn-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499905-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/88cwh3pypvrnnjcb77z3ljfrb93ngwyx-google-chrome-146.0.7680.80 \
  /nix/store/5b32k3rp9xwsbrvyap0izyhmjxwsykjn-netflix-via-google-chrome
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
