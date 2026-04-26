From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 552.0.0 -> 565.0.0
Date: Sun, 26 Apr 2026 02:45:44 +0000
Message-ID: <513090.c4321111489@nixpkgs.nixlore.dev>
In-Reply-To: <513090@nixpkgs.nixlore.dev>
References: <513090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513090#issuecomment-4321111489
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513090`
Commit: [`be8205a2a0bab0384deca31042b9b940fbcf24aa`](https://github.com/NixOS/nixpkgs/commit/be8205a2a0bab0384deca31042b9b940fbcf24aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be8205a2a0bab0384deca31042b9b940fbcf24aa..pull/513090/head))
Merge: [`a0d83e81eaab14d2c426623217c8eaafa51633d0`](https://github.com/NixOS/nixpkgs/commit/a0d83e81eaab14d2c426623217c8eaafa51633d0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24945467710

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513090-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8b33j4mcqdvsnaa4qczfl23xy9ccbjzc-cve-bin-tool-3.4 \
  /nix/store/mr6kkkzgc704azri4jfc0mh74cw3nmhp-cve-bin-tool-3.4-dist \
  /nix/store/4l0j6i8vrmhm5fmmil0960x1wp7ycicb-google-cloud-sdk-565.0.0 \
  /nix/store/khvnvj3as6isr2pl5azyhx33h4njrr5i-google-cloud-sdk-565.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513090-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zxdji89fdvlv9l88s4lrm2zg076lp1wk-cve-bin-tool-3.4 \
  /nix/store/dd76afh4ry33ry6824gxswdlpjyxnmlj-cve-bin-tool-3.4-dist \
  /nix/store/3gdg56g0p2z5wc4i5xxp1m881pd7i5m5-google-cloud-sdk-565.0.0 \
  /nix/store/8gas45b4n34rsfgrqwy161w5rq63fydx-google-cloud-sdk-565.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513090-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/is595ix2k5xl3qcfc77jppfjp24bxzla-google-cloud-sdk-565.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513090-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pz510zby42pv75xx8q3jdrvadshyb4ic-google-cloud-sdk-565.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- google-cloud-sdk
- google-cloud-sdk-gce

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- google-cloud-sdk
- google-cloud-sdk-gce

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- google-cloud-sdk

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- cve-bin-tool
- cve-bin-tool.dist

  :white_check_mark: 1 package built:

- google-cloud-sdk
