From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedpkg: 1.47 -> 1.48
Date: Tue, 03 Nov 2026 04:01:02 +0000
Message-ID: <582496.c6595108738@nixpkgs.nixlore.dev>
In-Reply-To: <582496@nixpkgs.nixlore.dev>
References: <582496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582496#issuecomment-6595108738
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582496`
Commit: [`d28da5f1bed96e07b93f99f276480e9f49b95808`](https://github.com/NixOS/nixpkgs/commit/d28da5f1bed96e07b93f99f276480e9f49b95808) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d28da5f1bed96e07b93f99f276480e9f49b95808..pull/582496/head))
Merge: [`7fe3f743831851792bf34cca62be2291abfaa943`](https://github.com/NixOS/nixpkgs/commit/7fe3f743831851792bf34cca62be2291abfaa943)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575155928/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hcx2qla71s7w1rj4xhy2srrwvx8yj2ph-fedpkg-1.48-dist \
  /nix/store/s1y50m2nrbmx1hl40m5l0kvhyda7i6hg-fedpkg-1.48
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/avzbc771v20b9wvkkcn0hwx5cnqgwnzj-fedpkg-1.48-dist \
  /nix/store/rrjmjqbl9xckzz2hvnd72qqyfnz2jx8k-fedpkg-1.48
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/748bi87gdzsvkxsh550lrn6n7qd5ps3l-fedpkg-1.48 \
  /nix/store/2myczdx556aqfavv8qlbm601n9zbrpr5-fedpkg-1.48-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fedpkg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fedpkg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fedpkg
