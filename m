From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm-web: 4.1.1 -> 4.1.2
Date: Fri, 23 Oct 2026 09:10:53 +0000
Message-ID: <554772.c6361508408@nixpkgs.nixlore.dev>
In-Reply-To: <554772@nixpkgs.nixlore.dev>
References: <554772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554772#issuecomment-6361508408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554772`
Commit: [`805d21d7f9cdea2c9124666c7194a06e5399256d`](https://github.com/NixOS/nixpkgs/commit/805d21d7f9cdea2c9124666c7194a06e5399256d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/805d21d7f9cdea2c9124666c7194a06e5399256d..pull/554772/head))
Merge: [`3cbc888c1a32fb904a92bc88bcf8fa2b4871b56d`](https://github.com/NixOS/nixpkgs/commit/3cbc888c1a32fb904a92bc88bcf8fa2b4871b56d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39929497309/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g31vy7rqy5zr66f0mh8iizg6g6gl3hsi-ifm-4.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1g17jcihxh0x1512pis3ljnfyl2pbwfp-ifm-4.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6xkkpry12j5s99hz82801yav5fq6pf1-ifm-4.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ifm-web

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ifm-web

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ifm-web
