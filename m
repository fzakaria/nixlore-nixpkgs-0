From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iroh-doctor: init at 0.101.0
Date: Wed, 17 Sep 2025 22:06:20 +0000
Message-ID: <443876.c3304696078@nixpkgs.nixlore.dev>
In-Reply-To: <443876@nixpkgs.nixlore.dev>
References: <443876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443876#issuecomment-3304696078
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443876`
Commit: [`790aec18276ae18a20d207a07e2362176457e606`](https://github.com/NixOS/nixpkgs/commit/790aec18276ae18a20d207a07e2362176457e606) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/790aec18276ae18a20d207a07e2362176457e606..pull/443876/head))
Merge: [`82aff2bc78d916c58a161b455be49dd6e855f523`](https://github.com/NixOS/nixpkgs/commit/82aff2bc78d916c58a161b455be49dd6e855f523)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17811484164

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443876-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6mabrxp18v8m8a25v819cppkllsdvqs3-iroh-doctor-0.91.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443876-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3ikicn734qsk23n69rlv7289y20wv3p-iroh-doctor-0.91.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443876-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/adf9iw45hs3n25mz6fpf4rka2y2s31j8-iroh-doctor-0.91.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443876-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7ahbvkv54x01hlvxxj26qa5v04m2k44-iroh-doctor-0.91.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iroh-doctor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iroh-doctor

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- iroh-doctor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- iroh-doctor
