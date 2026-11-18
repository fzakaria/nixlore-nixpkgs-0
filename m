From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwneye: 1.3.2 -> 1.4.0
Date: Wed, 18 Nov 2026 20:05:51 +0000
Message-ID: <589779.c6990120542@nixpkgs.nixlore.dev>
In-Reply-To: <589779@nixpkgs.nixlore.dev>
References: <589779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589779#issuecomment-6990120542
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589779`
Commit: [`a9728b99414f853df9abd95bc8cc6c002d945c36`](https://github.com/NixOS/nixpkgs/commit/a9728b99414f853df9abd95bc8cc6c002d945c36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9728b99414f853df9abd95bc8cc6c002d945c36..pull/589779/head))
Merge: [`5596fbbc752fe5a1908da59d21e6067cee1ea5ba`](https://github.com/NixOS/nixpkgs/commit/5596fbbc752fe5a1908da59d21e6067cee1ea5ba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44385362356/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8wslbdmy9hmc58v05ys0z8zggzib78ni-pwneye-1.4.0-dist \
  /nix/store/scqpmn36g0h6giglnd8yhypcg4kq1rfl-pwneye-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zz3m0rc6i8p9vx73mqkzxnk32pisph7v-pwneye-1.4.0-dist \
  /nix/store/b9w1f7rmm93civ3c2zk82g6dnn9d4mqb-pwneye-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wpdihzbch712cqayc2g78pbwk0px5n4w-pwneye-1.4.0-dist \
  /nix/store/jqafghvihg2zq8kf5mv71mj2nrp6m65b-pwneye-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pwneye

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pwneye

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pwneye
