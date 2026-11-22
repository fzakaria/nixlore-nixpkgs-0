From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-bin: 2.2.1 -> 2.2.2
Date: Sun, 22 Nov 2026 09:39:14 +0000
Message-ID: <591514.c7077284008@nixpkgs.nixlore.dev>
In-Reply-To: <591514@nixpkgs.nixlore.dev>
References: <591514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591514#issuecomment-7077284008
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591514`
Commit: [`31d95caace2e9e1da6b2597e26f8a81b311ee152`](https://github.com/NixOS/nixpkgs/commit/31d95caace2e9e1da6b2597e26f8a81b311ee152) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31d95caace2e9e1da6b2597e26f8a81b311ee152..pull/591514/head))
Merge: [`c64b1e8ab1d8a0b8a64f42db362513ee2009d329`](https://github.com/NixOS/nixpkgs/commit/c64b1e8ab1d8a0b8a64f42db362513ee2009d329)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45007219086/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s7gx1flajbgp055qmngcsli4vlymid79-vault-bin-2.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f5q0qlwspjfax85pawjzymsjvvv2hhsv-vault-bin-2.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gqfg8xynik4cpq9w9sjc6i2xzlmx76da-vault-bin-2.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vault-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vault-bin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vault-bin
