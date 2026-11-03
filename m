From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mactop: 2.1.5 -> 2.1.6
Date: Tue, 03 Nov 2026 12:13:19 +0000
Message-ID: <579282.c6603487733@nixpkgs.nixlore.dev>
In-Reply-To: <579282@nixpkgs.nixlore.dev>
References: <579282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579282#issuecomment-6603487733
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579282`
Commit: [`580fce1e315d521ff9a5d47bb3f6d1735fcc1eee`](https://github.com/NixOS/nixpkgs/commit/580fce1e315d521ff9a5d47bb3f6d1735fcc1eee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/580fce1e315d521ff9a5d47bb3f6d1735fcc1eee..pull/579282/head))
Merge: [`7c20d7e58a98f03143d1565bd25e72406bcfbf3f`](https://github.com/NixOS/nixpkgs/commit/7c20d7e58a98f03143d1565bd25e72406bcfbf3f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41633154674/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q454kinqakhibqavjf1c7zzr5gjsvvvz-mactop-2.1.6
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mactop
