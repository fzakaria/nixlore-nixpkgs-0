From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inshellisense: do not build against nodejs 24
Date: Mon, 05 Jan 2026 22:29:21 +0000
Message-ID: <476561.c3712307965@nixpkgs.nixlore.dev>
In-Reply-To: <476561@nixpkgs.nixlore.dev>
References: <476561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476561#issuecomment-3712307965
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476561`
Commit: [`df64d9297ce397d29380600b17869e9dd8242ce7`](https://github.com/NixOS/nixpkgs/commit/df64d9297ce397d29380600b17869e9dd8242ce7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df64d9297ce397d29380600b17869e9dd8242ce7..pull/476561/head))
Merge: [`b973062c1d4097ef5ad79dcb70030fedf9ae0ef0`](https://github.com/NixOS/nixpkgs/commit/b973062c1d4097ef5ad79dcb70030fedf9ae0ef0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20730991135

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476561-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qlzmr621mppxgq4cb6zrhirqdlhab9ha-inshellisense-0.0.1-rc.21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476561-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xb7r3qlpzl2xq5gj6y8j06vpbjlw3jyb-inshellisense-0.0.1-rc.21
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476561-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/34r2h97fg1m0598v6px8lpan20a77spf-inshellisense-0.0.1-rc.21
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476561-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9gwd1ml9if5lasnrx6w5bir6naqn83nj-inshellisense-0.0.1-rc.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inshellisense

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inshellisense

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- inshellisense

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- inshellisense
