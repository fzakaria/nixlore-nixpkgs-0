From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvm-libs: 23.11.0 -> 23.15.0
Date: Tue, 20 Oct 2026 23:55:05 +0000
Message-ID: <571755.c6304474179@nixpkgs.nixlore.dev>
In-Reply-To: <571755@nixpkgs.nixlore.dev>
References: <571755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571755#issuecomment-6304474179
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571755`
Commit: [`e15392100e280a046da7357f16e42303d529816c`](https://github.com/NixOS/nixpkgs/commit/e15392100e280a046da7357f16e42303d529816c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e15392100e280a046da7357f16e42303d529816c..pull/571755/head))
Merge: [`d69d365a4bdc134a673ee7659bf3c312bb6a9e64`](https://github.com/NixOS/nixpkgs/commit/d69d365a4bdc134a673ee7659bf3c312bb6a9e64)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39517305321/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwvnhz196bgfmfdn98yi5m23v90pdlrp-pg-gvm-22.6.18 \
  /nix/store/r628mj7vqk488yqygkgn7sr51km93qyi-pg-gvm-22.6.18 \
  /nix/store/4ap12lii6ibk7aa1n1mbaz09wbqv85aa-pg-gvm-22.6.18 \
  /nix/store/k1lfvm76hqbczzq1p0k9v3n04xcfif65-pg-gvm-22.6.18 \
  /nix/store/0fbzjy1qgaj3kghg72f4vm8ln9m8arsx-pg-gvm-22.6.18 \
  /nix/store/x8rvvrckg19sqfj3x38abxyjv5c6w9x0-gvm-libs-23.13.0 \
  /nix/store/arsyd0yl27z210slc9kg5brj5w60frv1-pg-gvm-22.6.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hdzn19jix4xqx76b6rwk5a4rc2gi3f8f-pg-gvm-22.6.18 \
  /nix/store/jjdsjgblb9b7hjpr0xfrjapqqz60iadm-pg-gvm-22.6.18 \
  /nix/store/kswfjspch2ap9bm76vqlqwcslx5bj5ia-pg-gvm-22.6.18 \
  /nix/store/d0qy1i8s3xj3xd0n4q04i5m8qxqag6am-pg-gvm-22.6.18 \
  /nix/store/kzya5h2k1wlgnzzh3kqplrbc3zmg6q1c-pg-gvm-22.6.18 \
  /nix/store/iaaccn4wbb2j96qcjxw311jyjpvd6q4y-pg-gvm-22.6.18 \
  /nix/store/n5bx0q6z82nfad3pn3ppfivq89wd6qs8-gvm-libs-23.13.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- openvas-scanner

  :white_check_mark: 7 packages built:

- gvm-libs
- postgresql15Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresql17Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql18Packages.pg-gvm)
- postgresql19Packages.pg-gvm
- postgresql14Packages.pg-gvm

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openvas-scanner

  :white_check_mark: 7 packages built:

- gvm-libs
- postgresql14Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresql17Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql18Packages.pg-gvm)
- postgresql19Packages.pg-gvm
- postgresql15Packages.pg-gvm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
