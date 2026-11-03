From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lizard: 1.24.1 -> 1.24.3
Date: Tue, 03 Nov 2026 06:58:18 +0000
Message-ID: <582073.c6597466907@nixpkgs.nixlore.dev>
In-Reply-To: <582073@nixpkgs.nixlore.dev>
References: <582073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582073#issuecomment-6597466907
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582073`
Commit: [`24e6c722c344b9d50809d3d43d93b30e528cb49d`](https://github.com/NixOS/nixpkgs/commit/24e6c722c344b9d50809d3d43d93b30e528cb49d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24e6c722c344b9d50809d3d43d93b30e528cb49d..pull/582073/head))
Merge: [`13e173a95562b935746947e857e0348ef5eeabc2`](https://github.com/NixOS/nixpkgs/commit/13e173a95562b935746947e857e0348ef5eeabc2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41591167946/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2j1phr8nz05p7y2q56cn3kpc92z0wgpr-python3.14-lizard-1.24.3-dist \
  /nix/store/5cp0j8hnk79dlqkg2inj545x3rcy4dmy-python3.13-lizard-1.24.3 \
  /nix/store/bxfhhspkbv1kb7jfra7glljk4xzh97bp-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/physrjr6mg8y5nrgsqq0pl68svb7cj8k-python3.13-pydriller-2.12 \
  /nix/store/5wsrkpkhjyggyxnna8jfjcaayw5gffzy-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/wmy39zyvnqiwsgcc77vk6afvsidliaqm-python3.13-lizard-1.24.3-dist \
  /nix/store/rjdm0qi468sw1xf2mgcz9w70g6v9bdp4-python3.14-pydriller-2.12 \
  /nix/store/k2x48qiz573ryjd4yf4bldh2la2l8xwy-python3.14-pydriller-2.12-dist \
  /nix/store/11wqjfyvypc7ps1gjpnnz9jlia68gg4g-python3.14-lizard-1.24.3 \
  /nix/store/97kdlwslwrn9mgf1ml03j4qf84w1kxq5-python3.13-pydriller-2.12-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ag9507j0zh0rd793wnk11n4v00yvwwld-python3.14-pydriller-2.12 \
  /nix/store/rrzfxxp63n7kf13a2zkplz51swb60k8b-python3.13-lizard-1.24.3 \
  /nix/store/zv0rslq8jlvbi9pmhgrj71crky8zjjbb-python3.14-pydriller-2.12-dist \
  /nix/store/imp9m04vhjz15011h55kmpq1s242z843-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/39mfny1y8cwii0b93g88cp21sppwxr2k-python3.13-pydriller-2.12 \
  /nix/store/pxjsk126iqrdjgmyx9h98l6ww3z0542a-python3.14-lizard-1.24.3-dist \
  /nix/store/kkjlv8dps16yl68dj4ha6l6l4l80m8yi-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/kv4nz22mgs6n0nh6siskxaphn30kyy3j-python3.14-lizard-1.24.3 \
  /nix/store/8rfplcbjsa26a50rg74n3d7g7dgdkw31-python3.13-lizard-1.24.3-dist \
  /nix/store/v5q9l5wiagmwkq49kb1fcwlwg4cpxpwb-python3.13-pydriller-2.12-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mh987ai00ybfwhyb5niymvii9bjcm1jy-python3.13-lizard-1.24.3 \
  /nix/store/ly6cj6bgd161nxav678amq1y2ny98vad-python3.14-pydriller-2.12 \
  /nix/store/2ih2dpmmrm0jwszq0nw0j2mg797qqrbx-python3.13-lizard-1.24.3-dist \
  /nix/store/hhdb4fs0ppzn2klcwdrl81vjh0z7p6bp-python3.14-lizard-1.24.3 \
  /nix/store/w5sq1cdlyb420dxxg0m322lc7r4dm8kl-python3.14-lizard-1.24.3-dist \
  /nix/store/apydshq4g0pkq79nmxwq5ylbpqqwhnd2-python3.13-pydriller-2.12 \
  /nix/store/ybjzvra6sr8rrpz4v891wssl3amgb8i9-python3.13-pydriller-2.12-dist \
  /nix/store/p3b0h2h5szb4jkdk8w2h3w9vsk5rl0zj-python3.14-pydriller-2.12-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.lizard
- python314Packages.lizard
- python314Packages.pydriller
- python313Packages.pydriller
- netboxPlugins.netbox-config-backup

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.lizard
- python314Packages.lizard
- python313Packages.pydriller
- python314Packages.pydriller
- netboxPlugins.netbox-config-backup

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.lizard
- python313Packages.pydriller
- python314Packages.lizard
- python314Packages.pydriller
