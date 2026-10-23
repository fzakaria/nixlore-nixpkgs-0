From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpleitk: 2.5.5 -> 2.5.6
Date: Fri, 23 Oct 2026 16:53:43 +0000
Message-ID: <547626.c6370143089@nixpkgs.nixlore.dev>
In-Reply-To: <547626@nixpkgs.nixlore.dev>
References: <547626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547626#issuecomment-6370143089
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547626`
Commit: [`85348d5e14bb19a8c35f846f4f12a790df164a6e`](https://github.com/NixOS/nixpkgs/commit/85348d5e14bb19a8c35f846f4f12a790df164a6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85348d5e14bb19a8c35f846f4f12a790df164a6e..pull/547626/head))
Merge: [`49b2e838162fca8029562cea77e12466a6317f31`](https://github.com/NixOS/nixpkgs/commit/49b2e838162fca8029562cea77e12466a6317f31)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39972376588/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ch3s5k7irq0np5pm1dlrdm03w2gsjyv-python3.13-medpy-0.5.2-dist \
  /nix/store/qd6xpl7yhk1z7phazfiyzcnx6xqj4763-python3.13-medvol-0.0.20-dist \
  /nix/store/14smfabbd9bnkjd7cpkcnbrwrsl61ksl-python3.13-pyradiomics-3.1.0 \
  /nix/store/610kivy962g4ay0dv9q672w67fdws3qw-python3.14-medpy-0.5.2 \
  /nix/store/b85af48a1z51wwkcjynm53835slzs2an-python3.13-napari-nifti-0.0.19-dist \
  /nix/store/wkpmyc6gjd257m10sawn4rdsr48x1dl0-python3.14-medvol-0.0.20 \
  /nix/store/9m5mvdgg2d01mms12ri0bmw2y0k83ikf-simpleitk-2.5.6 \
  /nix/store/xhszfib0i33qmhbj0aidl47kjr43fxj4-python3.14-pyradiomics-3.1.0 \
  /nix/store/vbd81va3fsqwrciqbh5gkz2y2jfar86q-python3.13-medpy-0.5.2 \
  /nix/store/w3lm8xh7x6qwdjr6c4w2cbqf700xhpq1-python3.13-napari-nifti-0.0.19 \
  /nix/store/yq1cwqcrslr9h8cdlknpynp64mky9xgj-python3.14-medpy-0.5.2-dist \
  /nix/store/2rn790626mc5agad8y8b7h3f7064xzig-python3.13-simpleitk-2.5.6 \
  /nix/store/rbyb435nslxdmliba5djv4gmqy4miii4-python3.13-pyradiomics-3.1.0-dist \
  /nix/store/cd97jdy05y50hh13ar2nvs03l3b4pr87-python3.14-medvol-0.0.20-dist \
  /nix/store/xsclxmvxpib2g1rzav59ib4ca3n7hwgm-python3.13-medvol-0.0.20 \
  /nix/store/5h30vj25s4f7vk1fhhqnfjysl33bswcw-python3.13-simpleitk-2.5.6-dist \
  /nix/store/9sy1ajn57k9b9vbq3s1a1a0wdl1a37cm-python3.14-torchio-1.2.1-dist \
  /nix/store/ph7ccpswa04n3ni2b3365s1hb0j0vdr8-python3.13-torchio-1.2.1-dist \
  /nix/store/l6j3rylnxhvzd5q5y1nbsbyblrk52m3k-python3.13-torchio-1.2.1 \
  /nix/store/hx7w95lfhkn2s0aw8sll285q71fadlv2-python3.14-napari-nifti-0.0.19-dist \
  /nix/store/sjb9zaqabcypw09a67inv2bqqh8zgrya-python3.14-napari-nifti-0.0.19 \
  /nix/store/fb534c5gv4hk17l2n9ff5b1s07ig8p1c-python3.14-torchio-1.2.1 \
  /nix/store/d4fdjwia0hb14v11sair6lqms0ls6jy6-python3.14-pyradiomics-3.1.0-dist \
  /nix/store/ir7drwqlpjxpyy44fyz1bcvl82jvbvcr-python3.14-simpleitk-2.5.6-dist \
  /nix/store/a0ydsq18viaplyk4c1zi7lr0nb0456gc-python3.14-simpleitk-2.5.6
```
---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- python313Packages.pymedio
- python314Packages.pymedio

  :white_check_mark: 13 packages built:

- python313Packages.medvol
- python313Packages.napari-nifti
- python313Packages.medpy
- python313Packages.simpleitk
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.napari-nifti
- python314Packages.pyradiomics
- python314Packages.simpleitk
- python313Packages.pyradiomics
- simpleitk
- python313Packages.torchio
- python314Packages.torchio

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
