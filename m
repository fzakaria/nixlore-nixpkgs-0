From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.05] anytype: add custom update script
Date: Wed, 10 Sep 2025 13:00:17 +0000
Message-ID: <441753.c3274881779@nixpkgs.nixlore.dev>
In-Reply-To: <441753@nixpkgs.nixlore.dev>
References: <441753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441753#issuecomment-3274881779
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441753`
Commit: [`4eb5af0961b3c50d10249548dc9291f28ba7e606`](https://github.com/NixOS/nixpkgs/commit/4eb5af0961b3c50d10249548dc9291f28ba7e606) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4eb5af0961b3c50d10249548dc9291f28ba7e606..pull/441753/head))
Merge: [`f9a64e40c6c3eb08bd2cd77aae40aaf62fcb1f8d`](https://github.com/NixOS/nixpkgs/commit/f9a64e40c6c3eb08bd2cd77aae40aaf62fcb1f8d)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/17614150539

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441753-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/g4d2s7c6av8aa5784bsiqa6zi4w1glsz-anytype-heart-0.43.0-rc02 \
  /nix/store/178vhq9vcm1a9615qv5i8nflwxkxmsvx-anytype-0.49.2 \
  /nix/store/armavg31dwkx1nwbsgfc2yabkcqh9ybi-tantivy-go-1.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441753-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/kgb50rfky4n89n0vyk4cp9xwvg4m2clq-anytype-0.49.2 \
  /nix/store/0djmsrdxwxwhhfpigv8qwabygi3091cm-anytype-heart-0.43.0-rc02 \
  /nix/store/p0sn1spzwaf9i6lndnich86fcgabcgmv-tantivy-go-1.0.4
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
