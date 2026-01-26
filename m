From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.16.7 -> 1.17.3
Date: Mon, 26 Jan 2026 23:18:38 +0000
Message-ID: <484089.c3802220649@nixpkgs.nixlore.dev>
In-Reply-To: <484089@nixpkgs.nixlore.dev>
References: <484089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484089#issuecomment-3802220649
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484089`
Commit: [`783ef56bd1c5c76e1acaacd6051791df1e92a2d9`](https://github.com/NixOS/nixpkgs/commit/783ef56bd1c5c76e1acaacd6051791df1e92a2d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/783ef56bd1c5c76e1acaacd6051791df1e92a2d9..pull/484089/head))
Merge: [`ba876ec828b12bae56fa74ab91645645d2ad4801`](https://github.com/NixOS/nixpkgs/commit/ba876ec828b12bae56fa74ab91645645d2ad4801)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21376869810

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484089-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sc42npn2gk2vzl5j7x5b8gsbc1b1znfn-cargo-binstall-1.17.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484089-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fh734z2hjy4jq6gfhrnw3g1j869sl6x6-cargo-binstall-1.17.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484089-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cn1g5bgs8qdqmhqdxz6ihlbjadxbqpwx-cargo-binstall-1.17.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484089-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l4ygv0k77l5dw7in1bd621fx37f0l9xd-cargo-binstall-1.17.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-binstall
