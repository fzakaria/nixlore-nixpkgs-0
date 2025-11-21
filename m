From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runme: 3.15.4 -> 3.16.1, adopted by 7karni
Date: Fri, 21 Nov 2025 02:30:01 +0000
Message-ID: <463360.c3561057589@nixpkgs.nixlore.dev>
In-Reply-To: <463360@nixpkgs.nixlore.dev>
References: <463360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463360#issuecomment-3561057589
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463360  -a runme.passthru.tests`
Commit: [`3b59a5af0890f2f00ebe00c327327b977c9903f0`](https://github.com/NixOS/nixpkgs/commit/3b59a5af0890f2f00ebe00c327327b977c9903f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b59a5af0890f2f00ebe00c327327b977c9903f0..pull/463360/head))
Merge: [`761c403e1e2ee4bd8c6b2c8b4b7192bb55e206ed`](https://github.com/NixOS/nixpkgs/commit/761c403e1e2ee4bd8c6b2c8b4b7192bb55e206ed)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19557835358

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463360-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/36rjpxvc22iy2pd7y25aidcyx45slgk3-runme-3.16.1 \
  /nix/store/qzsahl6h9xzmpv205ikw9gq1s3nxwa14-runme-3.16.1-test-version
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463360-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/92m7hmbfhpxgj60jgzhhziq1m2rranrx-runme-3.16.1 \
  /nix/store/8ha8dqhd3r78qnhliajr7frgc5j26gk4-runme-3.16.1-test-version
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463360-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8lpl1mwkf8dkzplrzry8kbkzma3r9nam-runme-3.16.1 \
  /nix/store/rx2wp4bcmm3k4zrbrgvc1s032z7hgmll-runme-3.16.1-test-version
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463360-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kff0945w99dzxkdx05acr7dhn727dpy9-runme-3.16.1 \
  /nix/store/avv80jhc0v6dhvw7b8ahj1xvs3pkq892-runme-3.16.1-test-version
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- runme
- runme.passthru.tests.version

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- runme
- runme.passthru.tests.version

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- runme
- runme.passthru.tests.version

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- runme
- runme.passthru.tests.version
