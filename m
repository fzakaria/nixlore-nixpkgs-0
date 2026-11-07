From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tantivy-go: fix build with system libs
Date: Sat, 07 Nov 2026 08:03:54 +0000
Message-ID: <584296.c6704253402@nixpkgs.nixlore.dev>
In-Reply-To: <584296@nixpkgs.nixlore.dev>
References: <584296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584296#issuecomment-6704253402
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 584296`
Commit: [`224144fa38a7165dd191ab8bf3b761d6241a94b5`](https://github.com/NixOS/nixpkgs/commit/224144fa38a7165dd191ab8bf3b761d6241a94b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/224144fa38a7165dd191ab8bf3b761d6241a94b5..pull/584296/head))
Merge: [`3b1abee636a7b4cd3861b4d4f281a5599817802f`](https://github.com/NixOS/nixpkgs/commit/3b1abee636a7b4cd3861b4d4f281a5599817802f)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42352973310/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/n12fji5i60h163zg92wh1h9425wnv3ix-tantivy-go-1.0.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4dyks72n934aza31qwfbf4fzahdi5pdb-tantivy-go-1.0.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/s34syysj3gsa09h5jww7ncqmhzidjfpg-tantivy-go-1.0.6
```
---
### `x86_64-linux`
:x: 3 packages failed to build:

- anytype-cli
- anytype-heart
- anytype
:white_check_mark: 1 package built:

- tantivy-go

---
### `aarch64-linux`
:x: 3 packages failed to build:

- anytype-cli
- anytype-heart
- anytype
:white_check_mark: 1 package built:

- tantivy-go

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- anytype-cli
:white_check_mark: 1 package built:

- tantivy-go
