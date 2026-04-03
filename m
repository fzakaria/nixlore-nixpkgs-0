From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Fri, 03 Apr 2026 06:48:26 +0000
Message-ID: <497465.c4182188037@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4182188037
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497465`
Commit: [`47975ccceeca91972439a9e42b7923b1b88f7246`](https://github.com/NixOS/nixpkgs/commit/47975ccceeca91972439a9e42b7923b1b88f7246) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47975ccceeca91972439a9e42b7923b1b88f7246..pull/497465/head))
Merge: [`60ed85e16fbcb11abc2e7bfdf50062c714766dc4`](https://github.com/NixOS/nixpkgs/commit/60ed85e16fbcb11abc2e7bfdf50062c714766dc4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23934694536

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497465-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9pdk8rswfj3b1bxbpa2xvw06jf18qm36-t3code-0.0.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497465-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nlb93mdiv0i3spr66z67qp3vwvzdcpdc-t3code-0.0.15
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497465-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i56za31p3x1rivplf1xhwl004ixb98a2-t3code-0.0.15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497465-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3pqkxm7pwwzjqdf70k0ywy85w8hiy55p-t3code-0.0.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- t3code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- t3code

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- t3code

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- t3code
