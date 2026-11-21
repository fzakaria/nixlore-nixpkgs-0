From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qspeakers: 1.8.6 -> 1.8.7
Date: Sat, 21 Nov 2026 00:52:29 +0000
Message-ID: <590185.c7054557335@nixpkgs.nixlore.dev>
In-Reply-To: <590185@nixpkgs.nixlore.dev>
References: <590185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590185#issuecomment-7054557335
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590185`
Commit: [`990454b4c82033b8cd802778cb9de348d0d69a5a`](https://github.com/NixOS/nixpkgs/commit/990454b4c82033b8cd802778cb9de348d0d69a5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/990454b4c82033b8cd802778cb9de348d0d69a5a..pull/590185/head))
Merge: [`3eb816651eb27d16dbae7c47d8b427fe98798737`](https://github.com/NixOS/nixpkgs/commit/3eb816651eb27d16dbae7c47d8b427fe98798737)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44840027805/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/clla058mh59g87x7ww1na3whws2n4kcw-qspeakers-1.8.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nrggq741s66s2slnq3h5i7msdbdhm2m8-qspeakers-1.8.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qspeakers

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qspeakers

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- qspeakers
