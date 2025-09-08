From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] anytype: 0.46.5 -> 0.49.2
Date: Mon, 08 Sep 2025 12:46:13 +0000
Message-ID: <441083.c3266137762@nixpkgs.nixlore.dev>
In-Reply-To: <441083@nixpkgs.nixlore.dev>
References: <441083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441083#issuecomment-3266137762
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441083`
Commit: [`bc8fcb18875992ae028642415e4f25c520bc5ead`](https://github.com/NixOS/nixpkgs/commit/bc8fcb18875992ae028642415e4f25c520bc5ead) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc8fcb18875992ae028642415e4f25c520bc5ead..pull/441083/head))
Merge: [`d5d49bd606d66fb804bb67d5bea4103e65ea89e9`](https://github.com/NixOS/nixpkgs/commit/d5d49bd606d66fb804bb67d5bea4103e65ea89e9)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/17550872696

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441083-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/l7gbnqk9kkkbmzy4y6zl4njayz8b8iav-anytype-heart-0.43.0-rc02 \
  /nix/store/5j7gp618f6a4c1hbcds8dqn4l9zla223-anytype-0.49.2 \
  /nix/store/33g1d412sifyr4cah80dj34727wry8x5-tantivy-go-1.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441083-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/3i08k0ys0fh1yqkl7yxvyrsbsfsjafbq-anytype-0.49.2 \
  /nix/store/hlfcvpv1l0g1rzwz04k09jy8n6hryahk-anytype-heart-0.43.0-rc02 \
  /nix/store/mp7mhix5304iq7n9g9l99gzq33f6pdcm-tantivy-go-1.0.4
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

Even though this is a major update, Anytype needs to remain up-to-date, or the synchronization will stop working.
