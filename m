From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apprise: 2.3.0 -> 2.4.0
Date: Tue, 08 Dec 2026 01:38:05 +0000
Message-ID: <598855.c7502174658@nixpkgs.nixlore.dev>
In-Reply-To: <598855@nixpkgs.nixlore.dev>
References: <598855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598855#issuecomment-7502174658
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 598855`
Commit: [`5e03e3a6704f1e05a4cc73663f89bf2b2c5656bb`](https://github.com/NixOS/nixpkgs/commit/5e03e3a6704f1e05a4cc73663f89bf2b2c5656bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e03e3a6704f1e05a4cc73663f89bf2b2c5656bb..pull/598855/head))
Merge: [`156b045745f6e1b46e0b9eed587beab1b113c351`](https://github.com/NixOS/nixpkgs/commit/156b045745f6e1b46e0b9eed587beab1b113c351)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47957239040/attempts/1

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
  /nix/store/c4nwp78wdg4kgs67bgwz8f4xa4am8x96-pinchflat-2025.9.26 \
  /nix/store/mamlw5dx9h4gxwynmxkpc71f5dbi0109-unifi-protect-backup-0.11.0 \
  /nix/store/4cmwrh883cbna5867h18kcqjhsva1qkm-borgmatic-2.1.7-dist \
  /nix/store/jh63mhq4y1ynkfzh3ny22iwa52nwjlb0-python3.14-apprise-2.4.0-dist \
  /nix/store/1k4dk5rinnhf7ms2jdpcfrfx7cvhcfyq-python3.14-apprise-2.4.0 \
  /nix/store/g2b9s2cz3x5iin2n7gpwlpd7bjzzl3bv-shelfmark-1.7.2 \
  /nix/store/zbriys10mgbz9zns8zagccrgaz3711jr-prometheus-borgmatic-exporter-0.6.1-dist \
  /nix/store/i63w0jlghj6xv7qpdnfbgla7622r4hbk-python3.14-apprise-2.4.0 \
  /nix/store/r8sfm2fnb7cvi3z8883dqih5gyapg52n-nemorosa-0.5.0-dist \
  /nix/store/9fvc223v2xk9l2px9yfamilq2lnrwv4f-python3.13-prefect-3.9.5-dist \
  /nix/store/ivs6kpc97lfqinq2kb9d640113z31kvv-python3.13-apprise-2.4.0-dist \
  /nix/store/m71jnlhqnvb42ap6fgxsa2pam7crma8g-borgmatic-2.1.7 \
  /nix/store/jc9mxwzxm8sx6hp65znf4khi76xj62pl-python3.14-prefect-3.9.5-dist \
  /nix/store/yhw074cmsd6ar9hff51a40wbihcvpp29-python3.14-prefect-3.9.5-dist \
  /nix/store/lp0n060pzlzjnvq272iy6cgycqy5bdq5-python3.14-prefect-3.9.5 \
  /nix/store/yl9y0i12xj0ww85mq25l2m7yyappq7vb-python3.14-apprise-2.4.0-dist \
  /nix/store/q2hf4ch57hczjdzm4blv9nra6vyqbq29-python3.14-prefect-3.9.5 \
  /nix/store/vjnp16i2w7hg41grxg340gh66vg439yr-unifi-protect-backup-0.11.0-dist \
  /nix/store/3ncpa59kcql4b6rvcjn9piy5navgif6x-moonraker-0.10.0 \
  /nix/store/3fcfgcsz2qfcsfrvk2ggam6rhhx9vcll-pinchflat-ngx-2026.11.2 \
  /nix/store/c5sd9gcy82h33h89m9rf1gmg98sjbjwq-healthchecks-5.0.3 \
  /nix/store/idqm27jmzw5p3xww8qzifry7smlpsc20-python3.13-prefect-3.9.5 \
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
