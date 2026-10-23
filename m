From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brickstore: 2026.3.2 -> 2026.9.1
Date: Fri, 23 Oct 2026 16:59:18 +0000
Message-ID: <546979.c6370251339@nixpkgs.nixlore.dev>
In-Reply-To: <546979@nixpkgs.nixlore.dev>
References: <546979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546979#issuecomment-6370251339
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 546979`
Commit: [`90a33deaa4bdc7534c59481687ba7379323ff1c6`](https://github.com/NixOS/nixpkgs/commit/90a33deaa4bdc7534c59481687ba7379323ff1c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90a33deaa4bdc7534c59481687ba7379323ff1c6..pull/546979/head))
Merge: [`42695084c30d75f72ea22f8bd77e229e7a8cc3fa`](https://github.com/NixOS/nixpkgs/commit/42695084c30d75f72ea22f8bd77e229e7a8cc3fa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39990096345/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/02acinzw2lrn6ciyqjxynhk1iff5qskm-brickstore-2026.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36vgnj9ycd91ywbnnsnqqd842bm8acyf-brickstore-2026.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brickstore

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brickstore

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
