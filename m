From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-language-server: install shell completion
Date: Sun, 04 Jan 2026 16:21:30 +0000
Message-ID: <476681.c3708222214@nixpkgs.nixlore.dev>
In-Reply-To: <476681@nixpkgs.nixlore.dev>
References: <476681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476681#issuecomment-3708222214
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476681`
Commit: [`ea78df58fbf372d3de7804f36a6a31b13fbcebd1`](https://github.com/NixOS/nixpkgs/commit/ea78df58fbf372d3de7804f36a6a31b13fbcebd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea78df58fbf372d3de7804f36a6a31b13fbcebd1..pull/476681/head))
Merge: [`67f61875318c7339f829ec869213affcb74e1300`](https://github.com/NixOS/nixpkgs/commit/67f61875318c7339f829ec869213affcb74e1300)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20695619883

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476681-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/adgs7km45a2zizic7if6fq30xxzv5lh8-docker-language-server-0.20.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476681-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8sq22xr96fr6gmr4dcdhc807kcfsbqxs-docker-language-server-0.20.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476681-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cjipm8yvk8bg41z5zfksmid61h0r2h40-docker-language-server-0.20.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476681-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xd5byg93di4lw0j63gmg8wzjz4vwl4j0-docker-language-server-0.20.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- docker-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- docker-language-server

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- docker-language-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- docker-language-server
