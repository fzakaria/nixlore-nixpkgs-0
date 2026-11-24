From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclonedx-python: 7.6.0 -> 9.0.2
Date: Tue, 24 Nov 2026 22:20:01 +0000
Message-ID: <586891.c7146099558@nixpkgs.nixlore.dev>
In-Reply-To: <586891@nixpkgs.nixlore.dev>
References: <586891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586891#issuecomment-7146099558
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 586891`
Commit: [`d0783a54c3883f1ce62153036f802f768b309ab6`](https://github.com/NixOS/nixpkgs/commit/d0783a54c3883f1ce62153036f802f768b309ab6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0783a54c3883f1ce62153036f802f768b309ab6..pull/586891/head))
Merge: [`20498b2718b7a4d5a621d182ed6758bbe11f5c7a`](https://github.com/NixOS/nixpkgs/commit/20498b2718b7a4d5a621d182ed6758bbe11f5c7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45497950751/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zjykjv1z1dyw17khpcairl2n5jdahl1c-sbom-compliance-tool-0.0.11 \
  /nix/store/524cmfni2if1grlfyf115x7cdhb36v2k-cyclonedx-python-9.0.0-dist \
  /nix/store/n3gc765879yqm63gv5mvd93y6w2272hk-sbom-compliance-tool-0.0.11-dist \
  /nix/store/jy47r6prb916af11z0l7k190r2sbm7dp-cyclonedx-python-9.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9y8vvl54j24yvs6qs6vhrs4m8s28qyb1-sbom-compliance-tool-0.0.11-dist \
  /nix/store/ih6b8gijywzfccdq3bb542nz4iz52vvf-sbom-compliance-tool-0.0.11 \
  /nix/store/l58zs33pwx8231bxhhi0zyj4g6nxvvnc-cyclonedx-python-9.0.0-dist \
  /nix/store/dqsny8nav4w7s42y0n2izw0dp397npvz-cyclonedx-python-9.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0pvahgkdkrp4lgq179vrspn13yrbjbf9-cyclonedx-python-9.0.0 \
  /nix/store/5sdvbav1rwz2swcl9pv75vhxq3wdmwk5-cyclonedx-python-9.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cyclonedx-python
- sbom-compliance-tool

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cyclonedx-python
- sbom-compliance-tool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cyclonedx-python
