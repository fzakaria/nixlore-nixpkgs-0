From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: 26.3-256 -> 26.4-58
Date: Mon, 30 Nov 2026 13:05:52 +0000
Message-ID: <595546.c7279351943@nixpkgs.nixlore.dev>
In-Reply-To: <595546@nixpkgs.nixlore.dev>
References: <595546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595546#issuecomment-7279351943
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130130552.1O9YLQIVHyq4DwqUC18P5U8CdnxG-M0UZgl3Tor-saw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595546`
Commit: [`7b4bc30aa2465734f39bd65d1b0ddcd3f8b246a5`](https://github.com/NixOS/nixpkgs/commit/7b4bc30aa2465734f39bd65d1b0ddcd3f8b246a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b4bc30aa2465734f39bd65d1b0ddcd3f8b246a5..pull/595546/head))
Merge: [`60e2fdb1ef3252d8047634fe6515d7ea4c42959a`](https://github.com/NixOS/nixpkgs/commit/60e2fdb1ef3252d8047634fe6515d7ea4c42959a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46424111841/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7hxzsfkm3z873hs8dlbjhvxk8qgj37xs-papermc-26.3-271
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y7sa2n4qjynjnrcpvff9gfr6fjwr810l-papermc-26.3-271
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x4i8vbjyz4m2y85xb6h0rkdz6sfnjqlx-papermc-26.3-271
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- papermc (papermcServers.papermc)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- papermc (papermcServers.papermc)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- papermc (papermcServers.papermc, papermcServers.papermc-26_3)
