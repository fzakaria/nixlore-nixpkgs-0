From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-datastore: 2.27.0 -> 2.27.2
Date: Thu, 26 Nov 2026 04:38:34 +0000
Message-ID: <592745.c7182774575@nixpkgs.nixlore.dev>
In-Reply-To: <592745@nixpkgs.nixlore.dev>
References: <592745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592745#issuecomment-7182774575
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592745`
Commit: [`9ba3ff9b6f19483e3793b157b84ebc37fbe18f9f`](https://github.com/NixOS/nixpkgs/commit/9ba3ff9b6f19483e3793b157b84ebc37fbe18f9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ba3ff9b6f19483e3793b157b84ebc37fbe18f9f..pull/592745/head))
Merge: [`eb4e0190a0207f3d2482146fb452a07a5730d700`](https://github.com/NixOS/nixpkgs/commit/eb4e0190a0207f3d2482146fb452a07a5730d700)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45755302930/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rzd7g8ahb8iifl8llm2k7ym7n9argw02-python3.14-google-cloud-datastore-2.27.1 \
  /nix/store/y6mqfm1v2ygv6blpj2q0j6z9i5v0k7k7-python3.14-google-cloud-datastore-2.27.1-dist \
  /nix/store/vmk1zx8wihxkl4l6f3g9jmif3v7i1vdh-python3.13-google-cloud-datastore-2.27.1 \
  /nix/store/zr9kdlp8j370ssn0vw240a24r968g6mc-python3.13-google-cloud-datastore-2.27.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jb3q86nfpyqxm7g881zqvazz91jswd37-python3.14-google-cloud-datastore-2.27.1-dist \
  /nix/store/5b13yhkkj9zifks5cgqhhjd1615h9v5h-python3.14-google-cloud-datastore-2.27.1 \
  /nix/store/mll1mpw0rgbpm2g0824xdhg39zkqax6h-python3.13-google-cloud-datastore-2.27.1 \
  /nix/store/5pnjzx9bwq0jhg7qmqjnyknq8h0r4xxx-python3.13-google-cloud-datastore-2.27.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wdbslfq39nydlcacj5j4j1h82frh16mw-python3.13-google-cloud-datastore-2.27.1-dist \
  /nix/store/2isvwx4zxszb9aypbs0nmm6hd0izrnhx-python3.14-google-cloud-datastore-2.27.1-dist \
  /nix/store/1bk7z9k373bwwi4i3bgk91ph13hpiv6k-python3.13-google-cloud-datastore-2.27.1 \
  /nix/store/qqc25hlci0arr900an4pb9y5m517b49v-python3.14-google-cloud-datastore-2.27.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.google-cloud-datastore
- python313Packages.google-cloud-datastore

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.google-cloud-datastore
- python313Packages.google-cloud-datastore

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.google-cloud-datastore
- python314Packages.google-cloud-datastore
