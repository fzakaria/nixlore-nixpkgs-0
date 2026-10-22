From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.kaiju: 260608 -> 260910
Date: Thu, 22 Oct 2026 07:17:20 +0000
Message-ID: <568853.c6335080072@nixpkgs.nixlore.dev>
In-Reply-To: <568853@nixpkgs.nixlore.dev>
References: <568853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568853#issuecomment-6335080072
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568853`
Commit: [`3ee8d90535ff5d02210468dfd386280909ba5c72`](https://github.com/NixOS/nixpkgs/commit/3ee8d90535ff5d02210468dfd386280909ba5c72) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ee8d90535ff5d02210468dfd386280909ba5c72..pull/568853/head))
Merge: [`89916756ad5f8863b0429ec097d36ef50483a2ca`](https://github.com/NixOS/nixpkgs/commit/89916756ad5f8863b0429ec097d36ef50483a2ca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39634049572/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/055ii7bzcpazalqp1fr2hr5a041kkwvq-kaiju-260910
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pj9999i8y05y6v6v5x7g8iy11z01fhz2-kaiju-260910
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7g9x4n8zyqrv69f26nkv3pbg7hv91yi-kaiju-260910
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.kaiju

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.kaiju

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ghidra-extensions.kaiju
