From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.54.9 -> 0.54.11
Date: Fri, 27 Mar 2026 17:15:43 +0000
Message-ID: <504156.c4144080603@nixpkgs.nixlore.dev>
In-Reply-To: <504156@nixpkgs.nixlore.dev>
References: <504156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504156#issuecomment-4144080603
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504156`
Commit: [`e879d1dc78a7593927bcf8e27b875052181e40cc`](https://github.com/NixOS/nixpkgs/commit/e879d1dc78a7593927bcf8e27b875052181e40cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e879d1dc78a7593927bcf8e27b875052181e40cc..pull/504156/head))
Merge: [`9759a49e88739b0bd812e9257a6b89e01405106f`](https://github.com/NixOS/nixpkgs/commit/9759a49e88739b0bd812e9257a6b89e01405106f)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/23658255938

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504156-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4v8zx8mkzi5hk5ka3pgqbvdb04p7zivn-anytype-heart-0.49.0-rc08 \
  /nix/store/7j1wjkhlym504z4pzk8iwmz96msy0w0b-anytype-0.54.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504156-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4apf2yx6rm4yxsnd4d59nd8idrrydcan-anytype-0.54.11 \
  /nix/store/g6nbkkrv1iypx878sy8s3pyf3j184mrn-anytype-heart-0.49.0-rc08
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
