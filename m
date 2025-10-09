From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: fix hashes
Date: Thu, 09 Oct 2025 06:26:57 +0000
Message-ID: <450141.c3384301698@nixpkgs.nixlore.dev>
In-Reply-To: <450141@nixpkgs.nixlore.dev>
References: <450141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450141#issuecomment-3384301698
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450141`
Commit: [`9d31cd96485daf049d4206f2d2f41f4eb6c1ee8e`](https://github.com/NixOS/nixpkgs/commit/9d31cd96485daf049d4206f2d2f41f4eb6c1ee8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d31cd96485daf049d4206f2d2f41f4eb6c1ee8e..pull/450141/head))
Merge: [`5344008932036a937b8cfb20b58b40e7e63cb331`](https://github.com/NixOS/nixpkgs/commit/5344008932036a937b8cfb20b58b40e7e63cb331)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/18367370834

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450141-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/k9jzhklpb3316gs5r0s0jmkxjsbpmhdr-anytype-0.50.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450141-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/pyx9k1b2qs8bdk62b23wngjmkfbzlmmd-anytype-0.50.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anytype

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anytype

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

---
Interesting that it works for me on `x86_64-linux` locally with the original hashes, though...

We should then also backport the update manually.
