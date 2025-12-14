From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.5 -> 2.2.0.1, build from source, add update script
Date: Sun, 14 Dec 2025 23:02:30 +0000
Message-ID: <467649.c3652353585@nixpkgs.nixlore.dev>
In-Reply-To: <467649@nixpkgs.nixlore.dev>
References: <467649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467649#issuecomment-3652353585
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467649`
Commit: [`418eb8a88d8fa52f5301fe149ca84fa69b00afa4`](https://github.com/NixOS/nixpkgs/commit/418eb8a88d8fa52f5301fe149ca84fa69b00afa4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/418eb8a88d8fa52f5301fe149ca84fa69b00afa4..pull/467649/head))
Merge: [`8aa47d9b77ea038d2643c89f8c40a05459015470`](https://github.com/NixOS/nixpkgs/commit/8aa47d9b77ea038d2643c89f8c40a05459015470)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20215329242

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467649-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q34sd46lf0l2z3434qlpwvr8k7g4n11v-duplicati-2.2.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467649-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lpcj33v2zi7a8asf5bhjg4ryjbaagn53-duplicati-2.2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- duplicati

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- duplicati

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- duplicati

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- duplicati
