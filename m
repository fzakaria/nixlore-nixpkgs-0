From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [25.11] anytype: 0.53.1 -> 0.54.9
Date: Sat, 21 Mar 2026 18:02:52 +0000
Message-ID: <501978.c4103849334@nixpkgs.nixlore.dev>
In-Reply-To: <501978@nixpkgs.nixlore.dev>
References: <501978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501978#issuecomment-4103849334
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501978`
Commit: [`740123530879c706c629de01f491f65021fe7559`](https://github.com/NixOS/nixpkgs/commit/740123530879c706c629de01f491f65021fe7559) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/740123530879c706c629de01f491f65021fe7559..pull/501978/head))
Merge: [`394b29da026c273e2030be3b72c06f6d0b00d7d5`](https://github.com/NixOS/nixpkgs/commit/394b29da026c273e2030be3b72c06f6d0b00d7d5)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/23385247874

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501978-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/0v5shj2ckd0s5w0vyhkdlbxv8w0v20c2-anytype-heart-0.48.5 \
  /nix/store/z2mmvj8g5sync3gphasdyibwjc5rs9r0-anytype-0.54.9 \
  /nix/store/7kyi6cjasdx7z8z20swk9nyxmq9dfzmg-tantivy-go-1.0.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501978-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/kis89iws8cxmrdaw1pnqbpnzjk1mhygx-anytype-0.54.9 \
  /nix/store/irf085hh9w1pxm8jfq3yfb65q5pygd8m-anytype-heart-0.48.5 \
  /nix/store/lz4jijnx3b8si3mrmk698rsrkg1sp9v0-tantivy-go-1.0.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501978-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7x9ia6981qfmcw5427q0hjbh6i44kk56-tantivy-go-1.0.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501978-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/nzdp6lvinjmihh25f1sykvpirwma51vy-tantivy-go-1.0.6
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- anytype
- anytype-heart
- tantivy-go

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- anytype
- anytype-heart
- tantivy-go

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tantivy-go

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tantivy-go
