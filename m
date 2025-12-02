From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] elm-github-install: regenerate lockfile
Date: Tue, 02 Dec 2025 01:17:48 +0000
Message-ID: <466999.c3599680750@nixpkgs.nixlore.dev>
In-Reply-To: <466999@nixpkgs.nixlore.dev>
References: <466999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466999#issuecomment-3599680750
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466999`
Commit: [`369b5cdb488fdb88d2ae38d00c42f3fb88677756`](https://github.com/NixOS/nixpkgs/commit/369b5cdb488fdb88d2ae38d00c42f3fb88677756) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/369b5cdb488fdb88d2ae38d00c42f3fb88677756..pull/466999/head))
Merge: [`dbf9bfbb6ecf68444c85c1d1957f895867a866a9`](https://github.com/NixOS/nixpkgs/commit/dbf9bfbb6ecf68444c85c1d1957f895867a866a9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19843166689

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466999-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hr6qccqjhsmi7bzx8fgdsn1v72xvxb5w-elm-github-install-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466999-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vax5b6x72s72wvrz5680l4i39p3wijzh-elm-github-install-1.6.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466999-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dcaika5qbw8hk1aiql5dcwfz1qf9s7zp-elm-github-install-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466999-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hhi1rvqd8888v7l19w2fwdm1bmjr20ip-elm-github-install-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- elm-github-install

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- elm-github-install

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- elm-github-install

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- elm-github-install
