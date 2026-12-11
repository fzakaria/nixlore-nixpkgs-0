From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apprise: 2.3.0 -> 2.4.0
Date: Fri, 11 Dec 2026 01:41:14 +0000
Message-ID: <599574.c7606772932@nixpkgs.nixlore.dev>
In-Reply-To: <599574@nixpkgs.nixlore.dev>
References: <599574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599574#issuecomment-7606772932
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 599574`
Commit: [`839a11527e8485255fb7636cb5428d48410db289`](https://github.com/NixOS/nixpkgs/commit/839a11527e8485255fb7636cb5428d48410db289) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/839a11527e8485255fb7636cb5428d48410db289..pull/599574/head))
Merge: [`33c7e358e39800ef99e1097d8dbecd420fa35b31`](https://github.com/NixOS/nixpkgs/commit/33c7e358e39800ef99e1097d8dbecd420fa35b31)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48687952133/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pg6zlj89l2k3b61x7m3c9dsyy8q3ka1y-python3.13-apprise-2.4.0 \
  /nix/store/sw7r0mkw89z7bzrspv8zsl91l74mjiyy-pinchflat-2025.9.26 \
  /nix/store/aprhd77fm3xhm2s2q55lwgr6n416zbdg-unifi-protect-backup-0.11.0 \
  /nix/store/4cmwrh883cbna5867h18kcqjhsva1qkm-borgmatic-2.1.7-dist \
  /nix/store/jh63mhq4y1ynkfzh3ny22iwa52nwjlb0-python3.14-apprise-2.4.0-dist \
  /nix/store/1k4dk5rinnhf7ms2jdpcfrfx7cvhcfyq-python3.14-apprise-2.4.0 \
  /nix/store/x92lajdnhmw1fi8h84n0dqzfsy5xcmjh-shelfmark-1.7.2 \
  /nix/store/zbriys10mgbz9zns8zagccrgaz3711jr-prometheus-borgmatic-exporter-0.6.1-dist \
  /nix/store/i63w0jlghj6xv7qpdnfbgla7622r4hbk-python3.14-apprise-2.4.0 \
  /nix/store/r8sfm2fnb7cvi3z8883dqih5gyapg52n-nemorosa-0.5.0-dist \
  /nix/store/y1phakg61sm7hldjmhx8b9cg0ppqc746-python3.13-prefect-3.9.5-dist \
  /nix/store/ivs6kpc97lfqinq2kb9d640113z31kvv-python3.13-apprise-2.4.0-dist \
  /nix/store/m71jnlhqnvb42ap6fgxsa2pam7crma8g-borgmatic-2.1.7 \
  /nix/store/syd2sfys8kbma3mjdxf16h40jvxgv33d-python3.14-prefect-3.9.5-dist \
  /nix/store/plsykmyba24jx0bcx2a5d1hk35j5im3h-python3.14-prefect-3.9.5-dist \
  /nix/store/dk4c1al6db5pfsdbkbz9lipm1ajgygcq-python3.14-prefect-3.9.5 \
  /nix/store/yl9y0i12xj0ww85mq25l2m7yyappq7vb-python3.14-apprise-2.4.0-dist \
  /nix/store/jnl3m8qxhfm4s3gj4if0i0xi601ndmhr-python3.14-prefect-3.9.5 \
  /nix/store/kc4k3c8lpa8l7czwjc70zw8gd4j6wxa6-unifi-protect-backup-0.11.0-dist \
  /nix/store/8narwr5m6l7pfmnnz81pkxnwkhjhck28-moonraker-0.10.0 \
  /nix/store/3nc0sjfhnsvamsi7vlqhy4nnkdbdim05-pinchflat-ngx-2026.11.2 \
  /nix/store/jwyizy7cngl80hsplzvi8aghxillvnh1-healthchecks-5.0.3 \
  /nix/store/kvpcpparri7gab6c11gbqbcg370bj9i8-python3.13-prefect-3.9.5 \
  /nix/store/i5r73jm2pqqgh1n6v9sky4g57xk8f3hi-prometheus-borgmatic-exporter-0.6.1 \
  /nix/store/hxs2am5zfw224v1fcsfwlw9q1p6v2kgh-nemorosa-0.5.0
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mealie

  :white_check_mark: 15 packages built:

- apprise
- borgmatic
- healthchecks
- moonraker
- nemorosa
- pinchflat
- pinchflat-ngx
- prefect
- prometheus-borgmatic-exporter
- python313Packages.apprise
- python313Packages.prefect
- python314Packages.apprise
- python314Packages.prefect
- shelfmark
- unifi-protect-backup
