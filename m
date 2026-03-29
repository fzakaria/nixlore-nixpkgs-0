From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kermit: fix build
Date: Sun, 29 Mar 2026 05:56:59 +0000
Message-ID: <504607.c4149510954@nixpkgs.nixlore.dev>
In-Reply-To: <504607@nixpkgs.nixlore.dev>
References: <504607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504607#issuecomment-4149510954
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504607`
Commit: [`6e78440be181b22d2aa233c92bb30308f2ad36bb`](https://github.com/NixOS/nixpkgs/commit/6e78440be181b22d2aa233c92bb30308f2ad36bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e78440be181b22d2aa233c92bb30308f2ad36bb..pull/504607/head))
Merge: [`8208fb8722f9b57f411b1cf7c8a0f811d0f25763`](https://github.com/NixOS/nixpkgs/commit/8208fb8722f9b57f411b1cf7c8a0f811d0f25763)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23702620258

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504607-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/875j8i6zj92cjnnyp8dcdpy9bn6qgpdl-kermit-9.0.302
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504607-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f8l3q6xb70bs8v0gz0njdyzqwylyyjzr-kermit-9.0.302
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kermit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kermit
