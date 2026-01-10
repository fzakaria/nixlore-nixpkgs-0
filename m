From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.11] changelogger: 0.6.1 -> 0.7.0, modernize, adopt
Date: Sat, 10 Jan 2026 12:58:38 +0000
Message-ID: <478726.c3732673105@nixpkgs.nixlore.dev>
In-Reply-To: <478726@nixpkgs.nixlore.dev>
References: <478726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478726#issuecomment-3732673105
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478726`
Commit: [`94d3e26d63f367d67cc1d01bff719b929098d677`](https://github.com/NixOS/nixpkgs/commit/94d3e26d63f367d67cc1d01bff719b929098d677) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94d3e26d63f367d67cc1d01bff719b929098d677..pull/478726/head))
Merge: [`5baf8f39d1abc8aff42d7661a4fece6eff893503`](https://github.com/NixOS/nixpkgs/commit/5baf8f39d1abc8aff42d7661a4fece6eff893503)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20878579653

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478726-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zpwrlcj1ahy2s4dfizcvrzmyjir4qqxj-changelogger-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478726-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fkxzz443gg7kdazzskyzirvis654hyyr-changelogger-0.7.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478726-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bl4pm6arvcdi1885awj5a84k71rjfm5s-changelogger-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478726-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ydkv0ixs3m5jrnrgdw0y476gpz0facyk-changelogger-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- changelogger

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- changelogger

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- changelogger

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- changelogger
