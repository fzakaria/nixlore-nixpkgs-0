From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-kvrocks-exporter: init at 1.0.9
Date: Tue, 12 May 2026 03:18:44 +0000
Message-ID: <511657.c4427047884@nixpkgs.nixlore.dev>
In-Reply-To: <511657@nixpkgs.nixlore.dev>
References: <511657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511657#issuecomment-4427047884
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511657`
Commit: [`bfcfb3c201e00645bbc42a2960e0e5e490e4ff74`](https://github.com/NixOS/nixpkgs/commit/bfcfb3c201e00645bbc42a2960e0e5e490e4ff74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bfcfb3c201e00645bbc42a2960e0e5e490e4ff74..pull/511657/head))
Merge: [`e17c3af121f47449c9a752075f9201c176717929`](https://github.com/NixOS/nixpkgs/commit/e17c3af121f47449c9a752075f9201c176717929)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/25709733352

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511657-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/xxyvjva4d3kc76d9i25pvg58xksvd528-kvrocks_exporter-1.0.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511657-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/m3karwidrh81sm3b972q9cq0ma6n8ly1-kvrocks_exporter-1.0.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511657-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/3zmk4hgdh7qyc6an5w9wxp3ji5iaqppi-kvrocks_exporter-1.0.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511657-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/kxmqilzwpqbkk5fsynm512jx1p73qy8n-kvrocks_exporter-1.0.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-kvrocks-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-kvrocks-exporter

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- prometheus-kvrocks-exporter

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- prometheus-kvrocks-exporter
