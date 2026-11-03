From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplib: 0.58.0 -> 0.66.0
Date: Tue, 03 Nov 2026 13:22:16 +0000
Message-ID: <572331.c6604958182@nixpkgs.nixlore.dev>
In-Reply-To: <572331@nixpkgs.nixlore.dev>
References: <572331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572331#issuecomment-6604958182
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 572331`
Commit: [`7f7e181a7245e322d1f372b32f3d36c4d9c0f21a`](https://github.com/NixOS/nixpkgs/commit/7f7e181a7245e322d1f372b32f3d36c4d9c0f21a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f7e181a7245e322d1f372b32f3d36c4d9c0f21a..pull/572331/head))
Merge: [`547edc6e6285cfb3b8b7bd131353e76971300d1e`](https://github.com/NixOS/nixpkgs/commit/547edc6e6285cfb3b8b7bd131353e76971300d1e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41634015889/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wqfvf305wx6l8qy0zb2bf9ph1hib1w7l-shadps4-qtlauncher-0-unstable-2026-10-14 \
  /nix/store/q1wi00dsjm0m4d1p305i8v0rqlwi4wvn-bb-launcher-16.12 \
  /nix/store/c12hb6kmnyn1gl2g36hpvxlhhsid7y6c-falco-0.45.1 \
  /nix/store/drnvvc47npxa093wcz7bqcswgyap45gd-descent3-unwrapped-1.5.0-beta-unstable-2026-09-16 \
  /nix/store/z5cghn3j8rkkqc24ljgnc9jc604fz5pi-zeal-0.9.2 \
  /nix/store/v6pdaamv2g48dawy7c50agzbq8fakjjj-shadps4-0.20.0 \
  /nix/store/r8gcbmgvbm0pcplf5pbla7grd2393rr3-httplib-0.64.0 \
  /nix/store/x5qa04rr51300560909iwaxwv97ijxlc-descent3-1.5.0-beta-unstable-2026-09-16 \
  /nix/store/ra2dqnvg7xmjsjm0rywkhbync64crq72-beammp-launcher-2.8.1 \
  /nix/store/pkkdfynwkq86nbdd4s20ycqjnnhfg21a-azahar-2126.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cs8b8vz407q02gf5xkhzsf1hcgih06w8-httplib-0.64.0 \
  /nix/store/pjdl1hxki97c42vwixl3kmlgy05jjdff-azahar-2126.2 \
  /nix/store/dnvvj3x9ppq1m255pkja2ib2qswva4bb-descent3-1.5.0-beta-unstable-2026-09-16 \
  /nix/store/avi7c5di8ijl4mwgmkcxinpsr853lnx2-descent3-unwrapped-1.5.0-beta-unstable-2026-09-16 \
  /nix/store/430am2y4qh1sm8pqdzplj05gcyg561xc-zeal-0.9.2 \
  /nix/store/qk7lwqyik0rpf7bq182s3v6lzcnlyhma-falco-0.45.1 \
  /nix/store/y6wjxf4rrznwbac8xdd858y8zcjbwhxb-beammp-launcher-2.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q6ah5464zbazyc9aab92w1k8lfm040s9-httplib-0.64.0 \
  /nix/store/sdfzmmb99l1nrfhmdndxk17pay90kg22-zeal-0.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- beammp-launcher
- descent3
- descent3-unwrapped
- falco
- httplib
- shadps4
- bb-launcher
- zeal
- shadps4-qtlauncher
- azahar

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- beammp-launcher
- azahar
- descent3-unwrapped
- httplib
- descent3
- falco
- zeal

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- azahar

  :white_check_mark: 2 packages built:

- httplib
- zeal
