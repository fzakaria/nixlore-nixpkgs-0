From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.{synchronizer,smtml},owi: update
Date: Mon, 22 Dec 2025 19:42:16 +0000
Message-ID: <473303.c3683896670@nixpkgs.nixlore.dev>
In-Reply-To: <473303@nixpkgs.nixlore.dev>
References: <473303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473303#issuecomment-3683896670
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473303`
Commit: [`f7aeddee20bced229c27d41ed0c59cf9ba986919`](https://github.com/NixOS/nixpkgs/commit/f7aeddee20bced229c27d41ed0c59cf9ba986919) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7aeddee20bced229c27d41ed0c59cf9ba986919..pull/473303/head))
Merge: [`fc35d095d0cf90df2b67142030ece7503c1a57b8`](https://github.com/NixOS/nixpkgs/commit/fc35d095d0cf90df2b67142030ece7503c1a57b8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20442085144

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473303-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y5mvkbv1pwaf6c9y1z4hydrk69jbh6mq-ocaml5.3.0-smtml-0.17.0 \
  /nix/store/z3xy43ds7gi2c8zskf67w2dchknhalcs-ocaml5.3.0-synchronizer-0.2 \
  /nix/store/b1sw23x9k4rlfggjzcf9kd14k6l1vczc-ocaml5.3.0-owi-0.2-unstable-2025-12-22
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473303-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gzh7f5zyahzzvhrx5m8q20v022dwrlyq-ocaml5.3.0-smtml-0.17.0 \
  /nix/store/d90c6dzj5fvvmd1yj1i65nn6vdnd62f0-ocaml5.3.0-synchronizer-0.2 \
  /nix/store/kp83n9scvabl6fgfadwmqdqvbghy2h6h-ocaml5.3.0-owi-0.2-unstable-2025-12-22
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473303-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q0iad7l2xhz0rg69ddk7v6q53ij39jjz-ocaml5.3.0-smtml-0.17.0 \
  /nix/store/bqc69vx9pgmzr8clxnvskspz4yjppfi3-ocaml5.3.0-synchronizer-0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473303-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/aq32j8hvxrdd61bvgs9x273nbxg0skyk-ocaml5.3.0-smtml-0.17.0 \
  /nix/store/nr3c0rq1dqfhahfcgf0srfh9y45xlghm-ocaml5.3.0-synchronizer-0.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.smtml
- ocamlPackages.synchronizer
- owi

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.smtml
- ocamlPackages.synchronizer
- owi

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ocamlPackages.smtml
- ocamlPackages.synchronizer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ocamlPackages.smtml
- ocamlPackages.synchronizer
