From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmarc-metrics-exporter: 1.2.0 -> 1.3.0
Date: Sun, 03 May 2026 22:50:28 +0000
Message-ID: <516080.c4367370829@nixpkgs.nixlore.dev>
In-Reply-To: <516080@nixpkgs.nixlore.dev>
References: <516080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516080#issuecomment-4367370829
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516080`
Commit: [`8ee171347916654b5a809b44ebb4db8fc4b2f16f`](https://github.com/NixOS/nixpkgs/commit/8ee171347916654b5a809b44ebb4db8fc4b2f16f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ee171347916654b5a809b44ebb4db8fc4b2f16f..pull/516080/head))
Merge: [`cd36110ba0efa646207ad846895a39e556b999e4`](https://github.com/NixOS/nixpkgs/commit/cd36110ba0efa646207ad846895a39e556b999e4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25293008971

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516080-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wzn1106k6vsdnfy1sx1hvnrmdfslzmk7-dmarc-metrics-exporter-1.3.0 \
  /nix/store/7p8qd1v1wy41j7ja1jxfvc6nb81rlvhy-dmarc-metrics-exporter-1.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516080-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kgrmc3f6lc0ycmjw5w1cwaqpnjcr2svv-dmarc-metrics-exporter-1.3.0 \
  /nix/store/izlgln6cvf6z88xfzmi9ib071yn0jwi8-dmarc-metrics-exporter-1.3.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516080-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bbvsr7alhlvf5j0y6bsvp9jn0zz3iwg6-dmarc-metrics-exporter-1.3.0 \
  /nix/store/5i7l6qzrj0yb920mrhnyy7i1b6skh6n1-dmarc-metrics-exporter-1.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516080-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2ybmpd3c5mscx55ylf2gc6gm1xr9gr7k-dmarc-metrics-exporter-1.3.0 \
  /nix/store/kcagxqhrhqpi8aw5sfhb31rszdh2i89n-dmarc-metrics-exporter-1.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
