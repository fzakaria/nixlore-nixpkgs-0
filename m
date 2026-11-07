From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipman: 1.7.0 -> 1.7.1
Date: Sat, 07 Nov 2026 06:57:13 +0000
Message-ID: <584222.c6703632251@nixpkgs.nixlore.dev>
In-Reply-To: <584222@nixpkgs.nixlore.dev>
References: <584222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584222#issuecomment-6703632251
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584222`
Commit: [`1d990cd7c88fd3c73ae929511a4fea12bef53a96`](https://github.com/NixOS/nixpkgs/commit/1d990cd7c88fd3c73ae929511a4fea12bef53a96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d990cd7c88fd3c73ae929511a4fea12bef53a96..pull/584222/head))
Merge: [`1d7e9b977c01183159c6eeef53683903302eff59`](https://github.com/NixOS/nixpkgs/commit/1d7e9b977c01183159c6eeef53683903302eff59)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349051198/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0flm08sc1jklplayh5cqm6xspcxjj1i8-clipman-1.7.1-man \
  /nix/store/6cwsr59qwyh4016xavfvajs50l1f0k8g-clipman-1.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hriq8q2spz1v82mzqvlmfzjd1arqbzca-clipman-1.7.1 \
  /nix/store/2nw4jcxs6fdlk22d2g74n4prvnjkir44-clipman-1.7.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clipman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clipman
