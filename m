From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: 2026.1.0-unstable-2026-10-30 -> 2026.1.0-unstable-2026-11-25
Date: Mon, 30 Nov 2026 00:12:49 +0000
Message-ID: <595188.c7265066832@nixpkgs.nixlore.dev>
In-Reply-To: <595188@nixpkgs.nixlore.dev>
References: <595188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595188#issuecomment-7265066832
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595188`
Commit: [`5fa19b8ee0abc6f13df21f06846a8b4f895fa1f8`](https://github.com/NixOS/nixpkgs/commit/5fa19b8ee0abc6f13df21f06846a8b4f895fa1f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5fa19b8ee0abc6f13df21f06846a8b4f895fa1f8..pull/595188/head))
Merge: [`877c83861285efc24e1abe7f9b94ee5b1b96fed2`](https://github.com/NixOS/nixpkgs/commit/877c83861285efc24e1abe7f9b94ee5b1b96fed2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46326210479/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/phf0n77bn5k9l65avw2j3da8vg9dhw6f-opentrack-2026.1.0-unstable-2026-11-25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8595ilyd2rgsg0l511ylal7av08nr2a2-opentrack-2026.1.0-unstable-2026-11-25
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7v16pssdqlqp66bgah0k7lba7zhgfnn7-opentrack-2026.1.0-unstable-2026-11-25
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opentrack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opentrack

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opentrack
