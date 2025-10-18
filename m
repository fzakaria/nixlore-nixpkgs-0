From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] anytype: 0.50.4 -> 0.50.5
Date: Sat, 18 Oct 2025 18:41:35 +0000
Message-ID: <453290.c3418733249@nixpkgs.nixlore.dev>
In-Reply-To: <453290@nixpkgs.nixlore.dev>
References: <453290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453290#issuecomment-3418733249
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453290`
Commit: [`d302eba2bae354988389527767ab9e723c612196`](https://github.com/NixOS/nixpkgs/commit/d302eba2bae354988389527767ab9e723c612196) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d302eba2bae354988389527767ab9e723c612196..pull/453290/head))
Merge: [`8952e97e9a11c601b1c19c6b84696614fc2add92`](https://github.com/NixOS/nixpkgs/commit/8952e97e9a11c601b1c19c6b84696614fc2add92)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/18619422558

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453290-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/m71708xl5mxbl2fihk0m2898b505cjcy-anytype-heart-0.44.5 \
  /nix/store/rx0kimymyvp78qdda7qs6cfaiwzplg4g-anytype-0.50.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453290-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/51lfl5hkxhs2rsadxgnqrygv4cpfrhih-anytype-0.50.5 \
  /nix/store/h6311fg3nf3mj71hnsnnvl8p729dj31k-anytype-heart-0.44.5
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
