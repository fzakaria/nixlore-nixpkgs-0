From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Sat, 28 Nov 2026 07:51:44 +0000
Message-ID: <594460.c7236209065@nixpkgs.nixlore.dev>
In-Reply-To: <594460@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#issuecomment-7236209065
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128075144.rUFxLqBwJJ5z4mcgWkvGfGe5wsgeJ9ZtQoVwGX6hiQw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 594460`
Commit: [`46565696dd3035ccb54af487eee84f14769c485f`](https://github.com/NixOS/nixpkgs/commit/46565696dd3035ccb54af487eee84f14769c485f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46565696dd3035ccb54af487eee84f14769c485f..pull/594460/head))
Merge: [`9f779339a4fd066a4468b0eba00f4094860a0756`](https://github.com/NixOS/nixpkgs/commit/9f779339a4fd066a4468b0eba00f4094860a0756)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/46121259236/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/cf0q2j4hjbv14k0y1vwnfa6akmzrcm8a-python3.14-sherpa-onnx-2.0.3 \
  /nix/store/04pgpsf6nj1abymqsp3il245lzaijvsw-sherpa-onnx-2.0.3-python \
  /nix/store/ds1izngrlwdmgd3b9n98cpl9sa1346hz-nixpkgs-manual-27.05 \
  /nix/store/wqhaqjn3xz28pa8jsccnav0nw678cwm6-sherpa-onnx-2.0.3 \
  /nix/store/zlqd9zh4864qi5n85gcczz2b948gk2dd-python3.13-sherpa-onnx-2.0.3
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- nixpkgs-manual
- python313Packages.sherpa-onnx
- python314Packages.sherpa-onnx
- sherpa-onnx
