From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxsession: 0.5.6 -> 0.5.7
Date: Thu, 22 Oct 2026 11:13:26 +0000
Message-ID: <565386.c6339356411@nixpkgs.nixlore.dev>
In-Reply-To: <565386@nixpkgs.nixlore.dev>
References: <565386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565386#issuecomment-6339356411
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565386`
Commit: [`2cf4b22f40b7dd586318b61cc21387e41198fb40`](https://github.com/NixOS/nixpkgs/commit/2cf4b22f40b7dd586318b61cc21387e41198fb40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cf4b22f40b7dd586318b61cc21387e41198fb40..pull/565386/head))
Merge: [`9dc11877a2f063ee7ffe459a438602cf5c1a953c`](https://github.com/NixOS/nixpkgs/commit/9dc11877a2f063ee7ffe459a438602cf5c1a953c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39766339380/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gc05gy3jcn0wbnp3gn6zn03k86q1kvh1-lxsession-0.5.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d8vlm868i4yrgf781k3h30jg19d1ssj3-lxsession-0.5.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lxsession

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lxsession

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
