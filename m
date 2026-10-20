From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makehuman: fix compatibility with numpy 2 and python 3.12
Date: Tue, 20 Oct 2026 06:50:24 +0000
Message-ID: <452805.c6285172548@nixpkgs.nixlore.dev>
In-Reply-To: <452805@nixpkgs.nixlore.dev>
References: <452805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452805#issuecomment-6285172548
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 452805`
Commit: [`468c29739bb1ea759fe96960fc125efd572c1090`](https://github.com/NixOS/nixpkgs/commit/468c29739bb1ea759fe96960fc125efd572c1090) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/468c29739bb1ea759fe96960fc125efd572c1090..pull/452805/head))
Merge: [`67902966b5a571f78da108eee83a222bfeec1699`](https://github.com/NixOS/nixpkgs/commit/67902966b5a571f78da108eee83a222bfeec1699)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39381633743/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fkpj5282n00brjjby5n0k84n23gix71j-makehuman-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8yx6fp0jkq8idgrb37x9zg22c5j2ghw-makehuman-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vc63magkdcn0m9kf20vjn1bkhn6p6pic-makehuman-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- makehuman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- makehuman

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- makehuman
