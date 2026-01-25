From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ly: cleanup
Date: Sun, 25 Jan 2026 21:46:05 +0000
Message-ID: <483770.c3797284781@nixpkgs.nixlore.dev>
In-Reply-To: <483770@nixpkgs.nixlore.dev>
References: <483770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483770#issuecomment-3797284781
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483770`
Commit: [`86b12236f29c20d55075b34974a0b04a094b415a`](https://github.com/NixOS/nixpkgs/commit/86b12236f29c20d55075b34974a0b04a094b415a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86b12236f29c20d55075b34974a0b04a094b415a..pull/483770/head))
Merge: [`68ccc15085f23d8ed8e6e14b3103c8517a713c9d`](https://github.com/NixOS/nixpkgs/commit/68ccc15085f23d8ed8e6e14b3103c8517a713c9d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21340030944

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483770-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wc048dc4s7rxx1b3qyamqgmj203pbh5b-ly-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483770-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hiarbngx58bmm8zqsd5rygqyjpmmxxgb-ly-1.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ly

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ly
