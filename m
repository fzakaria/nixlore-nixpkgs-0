From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reka: init at 0-unstable-2026-08-16
Date: Wed, 21 Oct 2026 01:09:55 +0000
Message-ID: <549046.c6305473045@nixpkgs.nixlore.dev>
In-Reply-To: <549046@nixpkgs.nixlore.dev>
References: <549046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549046#issuecomment-6305473045
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 549046`
Commit: [`cdbaca9277a22384b0c10582824a271219b0e004`](https://github.com/NixOS/nixpkgs/commit/cdbaca9277a22384b0c10582824a271219b0e004) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cdbaca9277a22384b0c10582824a271219b0e004..pull/549046/head))
Merge: [`334120197adbb5f73387e721d0dc5e6fc83ea9b9`](https://github.com/NixOS/nixpkgs/commit/334120197adbb5f73387e721d0dc5e6fc83ea9b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39525157207/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4l63zfp1b01pjmkdy8namyl45bggsfp9-reka-0-unstable-2026-08-16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7bw23zchzdqx9f8a7flp1zhiid2xwyy1-reka-0-unstable-2026-08-16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reka

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reka

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
