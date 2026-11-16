From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: fix build on aarch64
Date: Mon, 16 Nov 2026 14:47:53 +0000
Message-ID: <585472.c6919736487@nixpkgs.nixlore.dev>
In-Reply-To: <585472@nixpkgs.nixlore.dev>
References: <585472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585472#issuecomment-6919736487
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 585472`
Commit: [`3222f0d72436097a625761785e66a12b039ba44f`](https://github.com/NixOS/nixpkgs/commit/3222f0d72436097a625761785e66a12b039ba44f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3222f0d72436097a625761785e66a12b039ba44f..pull/585472/head))
Merge: [`37566c028e5ef6174ce34de08efbf37982fea315`](https://github.com/NixOS/nixpkgs/commit/37566c028e5ef6174ce34de08efbf37982fea315)

Triggered by @gabyx (647437)
Logs: https://github.com/gabyx/nixpkgs-review-gha/actions/runs/43887715481/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/f58cm2gv04ygq4v30b79815ra0j2z3xs-gitlab-runner-19.5.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gitlab-runner
