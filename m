From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenv: 4.16.4 -> 4.16.9
Date: Sun, 29 Nov 2026 07:34:49 +0000
Message-ID: <594920.c7252560315@nixpkgs.nixlore.dev>
In-Reply-To: <594920@nixpkgs.nixlore.dev>
References: <594920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594920#issuecomment-7252560315
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594920`
Commit: [`b35509aceae194f67f17f721f9ba4991021700af`](https://github.com/NixOS/nixpkgs/commit/b35509aceae194f67f17f721f9ba4991021700af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b35509aceae194f67f17f721f9ba4991021700af..pull/594920/head))
Merge: [`9828edf9ee4bdbe404a3e6cae5560ba271fcafbd`](https://github.com/NixOS/nixpkgs/commit/9828edf9ee4bdbe404a3e6cae5560ba271fcafbd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46238222307/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y29s249rb8spbgg4kiwh08zy8mz3n5g5-tenv-4.16.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/niqg0ni8cd1pa5pzl10bcg9dn6kh0iv2-tenv-4.16.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xxi68vi01knz7n27gld7in47azdcdgij-tenv-4.16.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tenv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tenv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tenv
