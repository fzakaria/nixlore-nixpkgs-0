From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worktrunk-sync: 0.3.1 -> 0.6.1
Date: Wed, 18 Nov 2026 20:35:27 +0000
Message-ID: <589762.c6990871754@nixpkgs.nixlore.dev>
In-Reply-To: <589762@nixpkgs.nixlore.dev>
References: <589762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589762#issuecomment-6990871754
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589762`
Commit: [`1e83bce636e99d4265f8ed88563cd919f2475284`](https://github.com/NixOS/nixpkgs/commit/1e83bce636e99d4265f8ed88563cd919f2475284) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e83bce636e99d4265f8ed88563cd919f2475284..pull/589762/head))
Merge: [`a64ca3b7873e645e79f9ff22a5c2371041e2a914`](https://github.com/NixOS/nixpkgs/commit/a64ca3b7873e645e79f9ff22a5c2371041e2a914)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44390678266/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y1vnm03cybi7zxf0wcjgps25xkcspsq8-worktrunk-sync-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7115ajqnm4bwvr80kra1wbzfknih53wf-worktrunk-sync-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hnixs1dp3mghrbi7784wqzd4jm91r1sp-worktrunk-sync-0.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- worktrunk-sync

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- worktrunk-sync

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- worktrunk-sync
