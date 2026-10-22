From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.identify: 2.6.19 -> 2.6.20
Date: Thu, 22 Oct 2026 07:30:58 +0000
Message-ID: <568784.c6335301346@nixpkgs.nixlore.dev>
In-Reply-To: <568784@nixpkgs.nixlore.dev>
References: <568784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568784#issuecomment-6335301346
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568784`
Commit: [`dfc5ede1fb99175fa38e764b7174c4e6436d441d`](https://github.com/NixOS/nixpkgs/commit/dfc5ede1fb99175fa38e764b7174c4e6436d441d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfc5ede1fb99175fa38e764b7174c4e6436d441d..pull/568784/head))
Merge: [`2e9573eca3b1d703ee64980831ce1f9413d6b274`](https://github.com/NixOS/nixpkgs/commit/2e9573eca3b1d703ee64980831ce1f9413d6b274)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39638188966/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jx0a21x9ki18zhkvydvcvl3g5dyssw7x-jj-pre-push-0.5.1 \
  /nix/store/l7q37amaggy6yyx4kxwbzvsz6404s0wm-python3.14-identify-2.6.20-dist \
  /nix/store/5wmpwwnmna83z9ia7c0mqp8g35nh8rrj-pre-commit-4.7.0 \
  /nix/store/f56ac9wf0l6yg0ipillnh2wx0pg7pgr9-python3.13-identify-2.6.20 \
  /nix/store/grwndx31liwyy2sr0igq7zrgwvjkkkj4-tt-smi-6.7.0 \
  /nix/store/0zvxl4q2zfipz3dh8lfakasfdxa5f7lk-check-jsonschema-0.38.0-dist \
  /nix/store/40vjxx9smq85fp5h0pjap5pyjy6agdf5-check-jsonschema-0.38.0 \
  /nix/store/p64am8h2svm8718l0lwimlw5aaba4n2x-pre-commit-4.7.0-dist \
  /nix/store/z8a7iy22vdz1c9mjqrz9hqw6pnl2ahs2-python3.14-pyppeteer-ng-2.0.0rc13 \
  /nix/store/mbjln2innf0z2ykwvhs20ygav9q8n82z-changedetection-io-0.53.6 \
  /nix/store/q8psnfnwv2g0dqbyrwg771bzbrk4jx0b-changedetection-io-0.53.6-dist \
  /nix/store/zyxa7b4dkjbpbsggj2ba0qynlcbc5nz3-python3.14-pyppeteer-ng-2.0.0rc13-dist \
  /nix/store/cy543nxm8r4mbs5w00gfadflyglh3i3r-python3.13-identify-2.6.20-dist \
  /nix/store/sivppdf8swi7j6z0j5vqa0ay5j5bh3wj-python3.13-pyppeteer-ng-2.0.0rc13 \
  /nix/store/5qknikzbnk5jh2bymr5dsfniqd0xcwcb-python3.13-pyppeteer-ng-2.0.0rc13-dist \
  /nix/store/rw0vs2fpy4xbf6clm9k437mbbpiqf6fx-tt-smi-6.7.0-dist \
  /nix/store/4ikagcx2fq0rpasqlv0qpf2mrq5n2gmw-tt-system-tools-1.4.1 \
  /nix/store/p7yf0fg1zrwcwkajkz49rbqpdlmrdab7-python3.14-identify-2.6.20 \
  /nix/store/hail89sh0hlhjr95wl5221wp5jrrm5xi-tmuxplugin-tmux-which-key-0-unstable-2024-06-08 \
  /nix/store/g9zxwad77p3k9mx4a7q0fpx358li0k9p-jj-pre-push-0.5.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3p7yjkwf7wb397iida29r88a0j0v2k7-tt-smi-6.7.0 \
  /nix/store/jbyj1d5rdip4c4vk0sd1x1h7abpkljxi-changedetection-io-0.53.6-dist \
  /nix/store/vig84aqqxj0bmg4xhwchrz75h9s4syck-tmuxplugin-tmux-which-key-0-unstable-2024-06-08 \
  /nix/store/3hzv6xs36znfis8kc1daa2spl8fdyp4m-jj-pre-push-0.5.1-dist \
  /nix/store/ai7js297n0zrai7hhw9m4vaswzwgvwaa-python3.14-pyppeteer-ng-2.0.0rc13 \
  /nix/store/9dz0lvjyk1j0vv8rdwcl97b8mm49yqfl-python3.14-identify-2.6.20-dist \
  /nix/store/b72hk9i9gyqff6lsy5kacpr01vpywwl4-pre-commit-4.7.0 \
  /nix/store/2zrwl854p6ma4sxxd4sviqfdmmxh87lm-changedetection-io-0.53.6 \
  /nix/store/3y85aj5jd8x5vlg8avyayzzgmfjpbw6q-check-jsonschema-0.38.0 \
  /nix/store/n7hckchpss9v8zzkcv62d5gadl4dnlz3-python3.13-identify-2.6.20-dist \
  /nix/store/jdmhy353vsxz5s9nm1bql4mzwmzdin5k-tt-smi-6.7.0-dist \
  /nix/store/px0zkm5fsmzgqmlcsdmakyfirhjsbjk3-pre-commit-4.7.0-dist \
  /nix/store/vq1kj4zws6wrbcfw9ww9n3gbvwnm5b1f-tt-system-tools-1.4.1 \
  /nix/store/mddp5gn0sgdacrzrs88r49kdk4lf4j42-jj-pre-push-0.5.1 \
  /nix/store/4pxns6wiac40p4w49dk0c2v4hj2hjvm8-python3.13-pyppeteer-ng-2.0.0rc13-dist \
  /nix/store/w915jayh9lajsilfmbv72jf6figwf4wf-python3.13-identify-2.6.20 \
  /nix/store/s4wk2l58cn5fqckza4mrdkn6rmdxnc09-check-jsonschema-0.38.0-dist \
  /nix/store/v6nf0qb8mci187yivyb4pd01q6z21rg6-python3.13-pyppeteer-ng-2.0.0rc13 \
  /nix/store/5ibjhvc4c2f763qmbpnrkdvh0n3l47ha-python3.14-pyppeteer-ng-2.0.0rc13-dist \
  /nix/store/l08jfyw403hiw895knq62j25vsw0yrwh-python3.14-identify-2.6.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0cy9zv1lm94gq8n4yshwpcv39b2ncx37-python3.13-identify-2.6.20-dist \
  /nix/store/35nh0sgkmn4f5br05rf0447z7y74bhdr-python3.14-identify-2.6.20-dist \
  /nix/store/sk2q5bkjkm1lsdlaw0lhd373ygb0xdrc-python3.14-identify-2.6.20 \
  /nix/store/06568lz3198kpkmrkqs2934fc3ljbgam-python3.13-identify-2.6.20
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- check-jsonschema
- pre-commit
- jj-pre-push
- python313Packages.identify
- python314Packages.identify
- python314Packages.pyppeteer-ng
- tmuxPlugins.tmux-which-key
- python313Packages.pyppeteer-ng
- tt-smi
- tt-system-tools
- changedetection-io

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- check-jsonschema
- pre-commit
- jj-pre-push
- python313Packages.identify
- python314Packages.identify
- python313Packages.pyppeteer-ng
- tmuxPlugins.tmux-which-key
- python314Packages.pyppeteer-ng
- tt-system-tools
- tt-smi
- changedetection-io

---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- changedetection-io
- check-jsonschema
- jj-pre-push
- pre-commit
- python313Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng
- tmuxPlugins.tmux-which-key

  :white_check_mark: 2 packages built:

- python313Packages.identify
- python314Packages.identify
