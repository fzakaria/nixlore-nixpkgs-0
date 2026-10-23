From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juju: 4.0.12 -> 4.0.15
Date: Fri, 23 Oct 2026 06:49:19 +0000
Message-ID: <556062.c6359230058@nixpkgs.nixlore.dev>
In-Reply-To: <556062@nixpkgs.nixlore.dev>
References: <556062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556062#issuecomment-6359230058
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556062`
Commit: [`de224e8706d623b4c55e28eca0400c95808caa2d`](https://github.com/NixOS/nixpkgs/commit/de224e8706d623b4c55e28eca0400c95808caa2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de224e8706d623b4c55e28eca0400c95808caa2d..pull/556062/head))
Merge: [`68049cd3879b8ee4443cdcb8edcbedf07dbb182f`](https://github.com/NixOS/nixpkgs/commit/68049cd3879b8ee4443cdcb8edcbedf07dbb182f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39911993825/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/33xqi4y73n439zhxsyg9h9w6s4lsv1bm-juju-4.0.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zr2gk0x2jmqbr7ypiwjghlw0l9nqr2z6-juju-4.0.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3mfphr79631pag4aylm5vsc9p6ba5f8p-juju-4.0.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- juju

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- juju

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- juju
