From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/paperless: fix nginx defaulting to the name of the upstream for the Host header
Date: Sun, 22 Nov 2026 21:10:22 +0000
Message-ID: <591575.c7085843420@nixpkgs.nixlore.dev>
In-Reply-To: <591575@nixpkgs.nixlore.dev>
References: <591575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591575#issuecomment-7085843420
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 591575 -p nixosTests.paperless`
Commit: [`ca97e63dd0962cee3426270975a431fb89ae8ab6`](https://github.com/NixOS/nixpkgs/commit/ca97e63dd0962cee3426270975a431fb89ae8ab6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca97e63dd0962cee3426270975a431fb89ae8ab6..pull/591575/head))
Merge: [`a79e5f93ecb3e38c1181e4bd35b2e62742fac0a0`](https://github.com/NixOS/nixpkgs/commit/a79e5f93ecb3e38c1181e4bd35b2e62742fac0a0)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45069564087/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/5hz1si0xmpy65p5jrcf3fi34bns6r8rf-vm-test-run-paperless
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.paperless
