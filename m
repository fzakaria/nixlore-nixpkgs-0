From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.60.2 -> 1.61.1
Date: Mon, 30 Nov 2026 22:12:51 +0000
Message-ID: <595703.c7293527696@nixpkgs.nixlore.dev>
In-Reply-To: <595703@nixpkgs.nixlore.dev>
References: <595703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595703#issuecomment-7293527696
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595703`
Commit: [`d6c8433cd1c444d2c9867059173e490a5eac1221`](https://github.com/NixOS/nixpkgs/commit/d6c8433cd1c444d2c9867059173e490a5eac1221) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6c8433cd1c444d2c9867059173e490a5eac1221..pull/595703/head))
Merge: [`18cb8faa021cb3c34b82b2755e1cdbece4b65e28`](https://github.com/NixOS/nixpkgs/commit/18cb8faa021cb3c34b82b2755e1cdbece4b65e28)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46497177523/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gg4kh24x84xnyn3kkva75g3s7apd7bqj-goose-cli-1.61.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/45c8a0zxd861glg4k18597yas3qp9nm8-goose-cli-1.61.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7d49zr48mh5hjl0c0lxc8sw8dw07b26-goose-cli-1.61.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- goose-desktop

  :white_check_mark: 1 package built:

- goose-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goose-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- goose-cli
