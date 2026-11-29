From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-dnscollector: 3.3.7 -> 3.3.8
Date: Sun, 29 Nov 2026 01:30:52 +0000
Message-ID: <594549.c7248831138@nixpkgs.nixlore.dev>
In-Reply-To: <594549@nixpkgs.nixlore.dev>
References: <594549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594549#issuecomment-7248831138
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594549`
Commit: [`3aa10cb543f1cc17e7d7e330fc3850d5ffd03c91`](https://github.com/NixOS/nixpkgs/commit/3aa10cb543f1cc17e7d7e330fc3850d5ffd03c91) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3aa10cb543f1cc17e7d7e330fc3850d5ffd03c91..pull/594549/head))
Merge: [`360baa944022e5d0e5ca05a91c94fbe6127518a6`](https://github.com/NixOS/nixpkgs/commit/360baa944022e5d0e5ca05a91c94fbe6127518a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46210632858/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lzhpwi0xiliph0mhqpidg5klg96p1dng-go-dnscollector-3.3.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1m8yir4n2wb2p9gm540ddg90irgv283l-go-dnscollector-3.3.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3bw86yrfaz49ggvsggy284r8q1f9afv3-go-dnscollector-3.3.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-dnscollector

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-dnscollector

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-dnscollector
