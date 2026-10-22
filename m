From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.miou: 0.10.0 -> 0.10.3
Date: Thu, 22 Oct 2026 15:05:53 +0000
Message-ID: <564435.c6344042466@nixpkgs.nixlore.dev>
In-Reply-To: <564435@nixpkgs.nixlore.dev>
References: <564435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564435#issuecomment-6344042466
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564435`
Commit: [`39f5e4defc9b6af184fe0876925f95bf94224678`](https://github.com/NixOS/nixpkgs/commit/39f5e4defc9b6af184fe0876925f95bf94224678) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39f5e4defc9b6af184fe0876925f95bf94224678..pull/564435/head))
Merge: [`7301d3418e31c2d3034d7862e288ff708e48d759`](https://github.com/NixOS/nixpkgs/commit/7301d3418e31c2d3034d7862e288ff708e48d759)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39800082574/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1npwasc0ajy2481zka4mnpinbgdrdgk-ocaml5.5.1-multipart_form-miou-0.8.0 \
  /nix/store/pp1kqfx3yl4w1gayjcxah4xay2dv2df1-ocaml5.5.1-tls-miou-unix-2.1.3 \
  /nix/store/gbjadcq88sxx9alrmq99jys6p008nx3x-ocaml5.5.1-kapla-0.4.0 \
  /nix/store/g9268w1ci04ldvr2b9jics4dwalyhg4s-ocaml5.5.1-happy-eyeballs-miou-unix-2.0.2 \
  /nix/store/9s3fciy8q3qardpqlnxiwnkay6nwhbpp-ocaml5.5.1-dns-client-miou-unix-10.2.6 \
  /nix/store/r5lc2akgzna33n661jingzg8m17k4afm-ocaml5.5.1-miou-0.10.2 \
  /nix/store/x5bpvr8kyddifi34fkrmy2dlccc618rs-ocaml5.5.1-caqti-miou-2.3.2 \
  /nix/store/shrhxmgmdn958654i1g9yf592ri4vhnw-ocaml5.5.1-httpcats-0.3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2vl0ggc2bxhlwwhihbbwb6k377rvhd15-ocaml5.5.1-multipart_form-miou-0.8.0 \
  /nix/store/8wfxbdbrprkrnvc6r0gvpspcni1gjlv5-ocaml5.5.1-dns-client-miou-unix-10.2.6 \
  /nix/store/ngfdk88syrdvi91mr77nvrmqpl8gb7ql-ocaml5.5.1-tls-miou-unix-2.1.3 \
  /nix/store/2f508qn29122aigwr231kdzmx2ikp0yn-ocaml5.5.1-miou-0.10.2 \
  /nix/store/70i6d1hs6n59yyxd9w9ncxl0ibrj1sp6-ocaml5.5.1-kapla-0.4.0 \
  /nix/store/j4hkrwfhz0zvgl4x9ih14irnp2pmw1y4-ocaml5.5.1-caqti-miou-2.3.2 \
  /nix/store/p8hswvin6y905y0bykl3im4hs1nb32ld-ocaml5.5.1-happy-eyeballs-miou-unix-2.0.2 \
  /nix/store/0m9ds15ck7m8r6vg6f67yc8n26cfxqjc-ocaml5.5.1-httpcats-0.3.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y1lv3qrk8rzh0fcdkv6qa2rw301j1yaf-ocaml5.5.1-tls-miou-unix-2.1.3 \
  /nix/store/x22m3jhypd37wkr2mkqxgj5sn0gnbpcy-ocaml5.5.1-happy-eyeballs-miou-unix-2.0.2 \
  /nix/store/1m6dnxghbaznndb4nx5p92ig1190dqmf-ocaml5.5.1-kapla-0.4.0 \
  /nix/store/k3y9zhijpwgsn2dw2sd06g3ynlwsncyj-ocaml5.5.1-caqti-miou-2.3.2 \
  /nix/store/wk7pxjvdv8qc9313r08pqhvs23hcw37f-ocaml5.5.1-multipart_form-miou-0.8.0 \
  /nix/store/hg41cvj8973ykk9yfg7mkg4g60l61zpd-ocaml5.5.1-httpcats-0.3.3 \
  /nix/store/wspgc7sj6jrw6jbbhrd03gjkf71icicc-ocaml5.5.1-dns-client-miou-unix-10.2.6 \
  /nix/store/mazhi1ad47bycd4p1zbqcnk25br4xnwz-ocaml5.5.1-miou-0.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- ocamlPackages.caqti-miou (ocamlPackages_latest.caqti-miou)
- ocamlPackages.happy-eyeballs-miou-unix (ocamlPackages_latest.happy-eyeballs-miou-unix)
- ocamlPackages.dns-client-miou-unix (ocamlPackages_latest.dns-client-miou-unix)
- ocamlPackages.miou (ocamlPackages_latest.miou)
- ocamlPackages.multipart_form-miou (ocamlPackages_latest.multipart_form-miou)
- ocamlPackages.tls-miou-unix (ocamlPackages_latest.tls-miou-unix)
- ocamlPackages.httpcats (ocamlPackages_latest.httpcats)
- ocamlPackages.kapla (ocamlPackages_latest.kapla)

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- ocamlPackages.caqti-miou (ocamlPackages_latest.caqti-miou)
- ocamlPackages.happy-eyeballs-miou-unix (ocamlPackages_latest.happy-eyeballs-miou-unix)
- ocamlPackages.dns-client-miou-unix (ocamlPackages_latest.dns-client-miou-unix)
- ocamlPackages.miou (ocamlPackages_latest.miou)
- ocamlPackages.multipart_form-miou (ocamlPackages_latest.multipart_form-miou)
- ocamlPackages.tls-miou-unix (ocamlPackages_latest.tls-miou-unix)
- ocamlPackages.httpcats (ocamlPackages_latest.httpcats)
- ocamlPackages.kapla (ocamlPackages_latest.kapla)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- ocamlPackages.caqti-miou (ocamlPackages_latest.caqti-miou)
- ocamlPackages.dns-client-miou-unix (ocamlPackages_latest.dns-client-miou-unix)
- ocamlPackages.happy-eyeballs-miou-unix (ocamlPackages_latest.happy-eyeballs-miou-unix)
- ocamlPackages.httpcats (ocamlPackages_latest.httpcats)
- ocamlPackages.kapla (ocamlPackages_latest.kapla)
- ocamlPackages.miou (ocamlPackages_latest.miou)
- ocamlPackages.multipart_form-miou (ocamlPackages_latest.multipart_form-miou)
- ocamlPackages.tls-miou-unix (ocamlPackages_latest.tls-miou-unix)
