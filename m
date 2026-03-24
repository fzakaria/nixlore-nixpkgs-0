From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calcli: init at 0.1.2
Date: Tue, 24 Mar 2026 20:29:53 +0000
Message-ID: <502158.c4121163090@nixpkgs.nixlore.dev>
In-Reply-To: <502158@nixpkgs.nixlore.dev>
References: <502158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502158#issuecomment-4121163090
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502158`
Commit: [`dbfc3aab38ac0ade3555f7f2c54b552505260407`](https://github.com/NixOS/nixpkgs/commit/dbfc3aab38ac0ade3555f7f2c54b552505260407) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbfc3aab38ac0ade3555f7f2c54b552505260407..pull/502158/head))
Merge: [`5a6eba01638e38fb838ef55bf1e703db9f8f0c0a`](https://github.com/NixOS/nixpkgs/commit/5a6eba01638e38fb838ef55bf1e703db9f8f0c0a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23510393010

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502158-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pp4ll4c8b1svxfh0g6hc16n4sp180z8x-calcli-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502158-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c4s5bcy2ar9d89lk4d1900k9y6hfimgp-calcli-0.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502158-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g70hqb6sljisj43yi62y7ppiw50paydv-calcli-0.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502158-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v1li7knzyfk9hk8yskj5ndha912dysc3-calcli-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- calcli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- calcli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- calcli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- calcli
