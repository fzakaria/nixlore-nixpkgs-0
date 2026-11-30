From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sjasmplus: 1.24.0 -> 1.24.1
Date: Mon, 30 Nov 2026 00:47:17 +0000
Message-ID: <594995.c7265577125@nixpkgs.nixlore.dev>
In-Reply-To: <594995@nixpkgs.nixlore.dev>
References: <594995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594995#issuecomment-7265577125
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594995`
Commit: [`f415d384eff2f97666e325a6a1cdf089cdb774e5`](https://github.com/NixOS/nixpkgs/commit/f415d384eff2f97666e325a6a1cdf089cdb774e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f415d384eff2f97666e325a6a1cdf089cdb774e5..pull/594995/head))
Merge: [`980ba103e92f41569ca3092a0b0d209ef943bb9a`](https://github.com/NixOS/nixpkgs/commit/980ba103e92f41569ca3092a0b0d209ef943bb9a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46330069674/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yi2j7wwprx1kv52g4p2blyx330sjjjly-sjasmplus-1.24.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a8yp6mfg1hm5vg9a78kc6p6b4mmba5q4-sjasmplus-1.24.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s8q86z4nqdw772fj6ys67pmnd7n5arrq-sjasmplus-1.24.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sjasmplus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sjasmplus

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sjasmplus
