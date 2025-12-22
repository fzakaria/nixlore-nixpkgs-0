From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _86Box-with-roms: 5.2 -> 5.3
Date: Mon, 22 Dec 2025 20:17:55 +0000
Message-ID: <473188.c3684019170@nixpkgs.nixlore.dev>
In-Reply-To: <473188@nixpkgs.nixlore.dev>
References: <473188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473188#issuecomment-3684019170
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473188`
Commit: [`cf14f21e0b2b2f70c9b9e087050222dc8223eff2`](https://github.com/NixOS/nixpkgs/commit/cf14f21e0b2b2f70c9b9e087050222dc8223eff2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf14f21e0b2b2f70c9b9e087050222dc8223eff2..pull/473188/head))
Merge: [`b0694caddebb4a5a8c94cc18eb43bc2fa78363af`](https://github.com/NixOS/nixpkgs/commit/b0694caddebb4a5a8c94cc18eb43bc2fa78363af)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20442393589

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473188-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j8h9cd9jc1q8rn4lfh8hl447nh4vfb3m-86Box-5.3 \
  /nix/store/ldvmh5mlcc1cnipw5lp0s7zbwa3nyy7f-86Box-5.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473188-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/62pnx4vr2f07nw31zl7qs3piih6c26xi-86Box-5.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473188-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ccbn60d0p4whba8pzjx3fa3xngqgpkii-86Box-5.3 \
  /nix/store/s2g5i5vf93qnmxmdc02kmsc3xac1bxn0-86Box-5.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473188-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mdlch4f38i9sxky3qmpwsf5a54nm1acx-86Box-5.3 \
  /nix/store/shilb7f1s2bpyfdrh1pvq4gcl9ii9r41-86Box-5.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- _86Box
- _86Box-with-roms

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- _86Box

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- _86Box
- _86Box-with-roms

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- _86Box
- _86Box-with-roms
