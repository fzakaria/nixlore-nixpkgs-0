From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpylyzer: 2.2.1 -> 2.3.0b2
Date: Thu, 22 Oct 2026 06:52:53 +0000
Message-ID: <568976.c6334688827@nixpkgs.nixlore.dev>
In-Reply-To: <568976@nixpkgs.nixlore.dev>
References: <568976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568976#issuecomment-6334688827
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568976`
Commit: [`c5bc5a58b128253db8894d168217d651adaac00a`](https://github.com/NixOS/nixpkgs/commit/c5bc5a58b128253db8894d168217d651adaac00a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5bc5a58b128253db8894d168217d651adaac00a..pull/568976/head))
Merge: [`5c75941ccca5c58164a939ef01a5401c6944eadd`](https://github.com/NixOS/nixpkgs/commit/5c75941ccca5c58164a939ef01a5401c6944eadd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39630216715/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1rzj4phz5wb2q5817317c1hqng1x010p-python3.14-jpylyzer-2.3.0b1 \
  /nix/store/fvfqcsq8w935wgxa6jdmmjwj4aj3f7pv-python3.13-jpylyzer-2.3.0b1-dist \
  /nix/store/gaf52zz9lc8g9j5z49ynbh1hghiimqmd-python3.14-jpylyzer-2.3.0b1-dist \
  /nix/store/fzzrzdi6lihd5d3rdjrk8f830vwn1lbf-python3.13-jpylyzer-2.3.0b1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h405r03cfa0p05gnbww658787sky3sql-python3.14-jpylyzer-2.3.0b1 \
  /nix/store/rv0idkkmvg005zx51k1r5fa9kz7w4zr1-python3.14-jpylyzer-2.3.0b1-dist \
  /nix/store/43n17y74jq64n1g0g35qa6hyrh5787z9-python3.13-jpylyzer-2.3.0b1-dist \
  /nix/store/piisfnhm7b015lvwylffcrz4zamiml26-python3.13-jpylyzer-2.3.0b1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pqxd1j8mmlbbxza7ahw21f8nl5cjs81h-python3.13-jpylyzer-2.3.0b1 \
  /nix/store/qbl4l74cgsl89in63wfndq24dbvrazq2-python3.14-jpylyzer-2.3.0b1 \
  /nix/store/i0yjb37z0f4zqkbapvmcbrj9a4d2ckvx-python3.13-jpylyzer-2.3.0b1-dist \
  /nix/store/am4fbjd13pm057jbj65ca785n85mq1dv-python3.14-jpylyzer-2.3.0b1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- jpylyzer (python314Packages.jpylyzer)
- python313Packages.jpylyzer

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- jpylyzer (python314Packages.jpylyzer)
- python313Packages.jpylyzer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- jpylyzer (python314Packages.jpylyzer)
- python313Packages.jpylyzer
