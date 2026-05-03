From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchtastic: 0.10.2 -> 0.10.9
Date: Sun, 03 May 2026 23:04:31 +0000
Message-ID: <515948.c4367399056@nixpkgs.nixlore.dev>
In-Reply-To: <515948@nixpkgs.nixlore.dev>
References: <515948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515948#issuecomment-4367399056
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515948`
Commit: [`28357d43240a3c8b10f7af80703ef995d61f5305`](https://github.com/NixOS/nixpkgs/commit/28357d43240a3c8b10f7af80703ef995d61f5305) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28357d43240a3c8b10f7af80703ef995d61f5305..pull/515948/head))
Merge: [`cc3a8a038b6b9196ac1015a6d4c1c24f63dc875f`](https://github.com/NixOS/nixpkgs/commit/cc3a8a038b6b9196ac1015a6d4c1c24f63dc875f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25293240024

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515948-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3z16ggpkfh2sdqf41yll2bqgxsyp355a-fetchtastic-0.10.9 \
  /nix/store/62kk3qhicy8aaj48qrwnpvj496awd42v-fetchtastic-0.10.9-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515948-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3m6bc0cqz6q33bzbphjsd38g5nwk9fnz-fetchtastic-0.10.9 \
  /nix/store/krhyw2nyq6s9vw7mf89ifi4fs1w6z2iv-fetchtastic-0.10.9-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515948-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i4pmciq0c8m66lbvik3iy7yp62nxlzhj-fetchtastic-0.10.9 \
  /nix/store/m1qxcb7l6fbrxfiaf0cdbhsqzm8j4bfc-fetchtastic-0.10.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515948-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m96rdm7sz1kbyzzsfij0dp81izr4s0n8-fetchtastic-0.10.9 \
  /nix/store/ckdxiwxk3438nswcycn3cgn6fhf168cs-fetchtastic-0.10.9-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fetchtastic
- fetchtastic.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fetchtastic
- fetchtastic.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- fetchtastic
- fetchtastic.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- fetchtastic
- fetchtastic.dist
