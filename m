From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbang: 0.141.0 -> 0.145.0
Date: Thu, 22 Oct 2026 04:39:18 +0000
Message-ID: <565996.c6332848968@nixpkgs.nixlore.dev>
In-Reply-To: <565996@nixpkgs.nixlore.dev>
References: <565996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565996#issuecomment-6332848968
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022043918.mK3oEY-dJYgWcdwEGgB-1iQ-nSzHWzwezzD0VwnENFw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 565996`
Commit: [`2efece723a5b09ede6fb1ce80cad473cdc3478c1`](https://github.com/NixOS/nixpkgs/commit/2efece723a5b09ede6fb1ce80cad473cdc3478c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2efece723a5b09ede6fb1ce80cad473cdc3478c1..pull/565996/head))
Merge: [`2a363688e1ba79870c46928536c44c6475251205`](https://github.com/NixOS/nixpkgs/commit/2a363688e1ba79870c46928536c44c6475251205)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39722885671/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mka57i2bjyc59hkibwlybr3mh2c5wkhp-jabref-6.0-alpha.6 \
  /nix/store/9d8f77741i3r1bg0i1gkaabc90f51gpq-jbang-0.142.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xhl70bj0spiymabals74iflipmxmfiw5-jabref-6.0-alpha.6 \
  /nix/store/b1lsm3nx6vmrvha093wx0jq500g5snl3-jbang-0.142.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/za2i96rdvqk4xs0j9pgf3ilx3wj2qaz4-jbang-0.142.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- jbang
- jabref

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- jbang
- jabref

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jbang
