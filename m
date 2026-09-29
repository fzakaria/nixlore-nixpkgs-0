From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: build with -fno-strict-aliasing
Date: Tue, 29 Sep 2026 15:14:50 +0000
Message-ID: <568226.c5893101479@nixpkgs.nixlore.dev>
In-Reply-To: <568226@nixpkgs.nixlore.dev>
References: <568226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568226#issuecomment-5893101479
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`139e4f4`](https://github.com/Defelo/nixpkgs-review-gha/commit/139e4f486626410a9651e9ad8cff877f4b5515b8))

Command: `nixpkgs-review pr 568226 --tests`
Commit: [`df0892c4461e094320f4423f0706bf1701960177`](https://github.com/NixOS/nixpkgs/commit/df0892c4461e094320f4423f0706bf1701960177) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df0892c4461e094320f4423f0706bf1701960177..pull/568226/head))
Merge: [`b92a3ee0ef8c8ac1496494de631d025604a9e212`](https://github.com/NixOS/nixpkgs/commit/b92a3ee0ef8c8ac1496494de631d025604a9e212)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/36587629487/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pdxa7j0jmyjbkxgxvav9jzmk2j9a21jz-mergiraf-0.19.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-linux`
:x: 1 package still failing to build (also failed on master):

- mergiraf
