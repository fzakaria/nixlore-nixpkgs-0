From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdx-license-list-data: 3.28.0 -> 3.29.0
Date: Thu, 22 Oct 2026 17:56:35 +0000
Message-ID: <564002.c6347567543@nixpkgs.nixlore.dev>
In-Reply-To: <564002@nixpkgs.nixlore.dev>
References: <564002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564002#issuecomment-6347567543
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564002`
Commit: [`528601cf9fe9ff72383ea89ea05ebabca61167e0`](https://github.com/NixOS/nixpkgs/commit/528601cf9fe9ff72383ea89ea05ebabca61167e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/528601cf9fe9ff72383ea89ea05ebabca61167e0..pull/564002/head))
Merge: [`4fab7d279a06a44f34dbce323837990244164cec`](https://github.com/NixOS/nixpkgs/commit/4fab7d279a06a44f34dbce323837990244164cec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39807295234/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s5gpn3ia2529wymw7b89ks51rn44ws9d-platformio-6.2.0 \
  /nix/store/c6y05q4aqnnllmqjb59s5jfsg3rlhmr3-nix-init-0.3.6 \
  /nix/store/miq3i9bzfbzw6s4jiblhvi7y9b08jlpy-spdx-license-list-data-3.29.0-json \
  /nix/store/q1q8cbg5ym6r4kl75k813zaxhisd20bg-spdx-license-list-data-3.29.0-rdfxml \
  /nix/store/g0qxjqggsn7dwkbk4g5p9xid5bc388q2-esphome-2026.9.1-dist \
  /nix/store/ww86m5jvjb0zj5gjrwyg55b9vjm9bpmx-esphome-2026.9.1 \
  /nix/store/9p7hzjxj0wlm0z1dhki6issbbxyd39px-platformio-6.2.0-udev \
  /nix/store/4wcdmfh0j5rqmlp02di7lwya6d6430q0-spdx-license-list-data-3.29.0-rdfnt \
  /nix/store/ydxg976182w8r4jsz8ix8xyx994zvr9w-meshtasticd-2.8.1.8e6a88d \
  /nix/store/1xzl5j83x5rfa8fjdxzj715ppwha2xng-spdx-license-list-data-3.29.0-text \
  /nix/store/cjk2rc84syj4nylnkkmqs202pk9xns7w-nix-init-0.3.6 \
  /nix/store/9bq09pqwxxgki4mak8bg6q0fps2pjx6d-platformio-6.2.0 \
  /nix/store/7sp1w7dckv9rykznyi5sds8r4g65lh2s-spdx-license-list-data-3.29.0-template \
  /nix/store/cgc8i7bwvfyf6dvg7pp9ja3vx45r9n07-nix-init-0.3.6 \
  /nix/store/50cqq58y0iaxa1p8bxm82sc5k333z4j9-spdx-license-list-data-3.29.0-jsonld \
  /nix/store/wb1p5327cdfsffbx6ccwp9s3g0zik9gj-spdx-license-list-data-3.29.0-rdfa \
  /nix/store/80wjh4mkb7dw4zrfj63nxq4dbvry7qif-spdx-license-list-data-3.29.0 \
  /nix/store/ijka428isgrrmwb91kib7213mfcrlys4-spdx-license-list-data-3.29.0-rdfturtle \
  /nix/store/z6ixp5w2jrr5w61hwpgl6rbs978226gy-spdx-license-list-data-3.29.0-html \
  /nix/store/x627xv743c5j3caz4sj6sak90j9414hp-platformio-6.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d83wfk90qn54jyf198v1gl6w5337gan8-nix-init-0.3.6 \
  /nix/store/x4nl3npy2li5ki7q56b0z9kd52zm7yp8-esphome-device-builder-1.24.0 \
  /nix/store/a4ni27864dgns7iz2kjhi0rsh08w4r6a-spdx-license-list-data-3.29.0-json \
  /nix/store/07bnmng58akg9yx9x7xj5ss0p0agvz8i-spdx-license-list-data-3.29.0-html \
  /nix/store/kx7kc95x0l7rf0r42b0mprrkcy90p73g-spdx-license-list-data-3.29.0-rdfnt \
  /nix/store/ln92vynwz7akwmx41jf7lgqmp6xykpiv-esphome-device-builder-1.24.0-dist \
  /nix/store/k7x961663h1y7nawngkzymq1mlryrgaj-spdx-license-list-data-3.29.0-rdfturtle \
  /nix/store/lw30ichvq4rdbplgwcw6gbihl9mpx9s5-platformio-6.2.0-dist \
  /nix/store/vppjpjk9ja9b8mhmj2dpq46hwd9i75cw-meshtasticd-2.8.1.8e6a88d \
  /nix/store/y4ji11f3ap6c5rr5yiv351z7n387vhw7-spdx-license-list-data-3.29.0-rdfa \
  /nix/store/2k4w89q3mpd9n3pwbjhvcnp381wwb1yb-esphome-2026.9.1-dist \
  /nix/store/g5lp33kdxcxi2z10ajz866d55diz4y1y-nix-init-0.3.6 \
  /nix/store/6xqx6k6y9g5z6w7rmc48jailnwmzrrwz-spdx-license-list-data-3.29.0-template \
  /nix/store/8dxv5qs65rfa2rh8spgdbfhhcxgbq7r3-platformio-6.2.0-udev \
  /nix/store/am9y5jqz2qmqk0azcflkcnbjjcv9x1z8-nix-init-0.3.6 \
  /nix/store/vsxiyp3rr3w8z2scxxrycdszig4cr346-spdx-license-list-data-3.29.0-rdfxml \
  /nix/store/zpygxf4cnqdqx1rp12m7h80gmssxzbdx-spdx-license-list-data-3.29.0 \
  /nix/store/h9in3147jc6h9kig52wqapx7qs1a8ii6-spdx-license-list-data-3.29.0-jsonld \
  /nix/store/wp573zg4h9f47mczn0s7jrlr6qfhb3dk-platformio-6.2.0 \
  /nix/store/885gsb6n5kqwmhjlprk8k67plma4lbl6-platformio-6.2.0 \
  /nix/store/3v6ydqh2dc6dgcv6gp6j0gcx1wibhha6-spdx-license-list-data-3.29.0-text \
  /nix/store/1c15v80arc5pya051rwlgdsq0jjkpzwa-esphome-2026.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wbas2d990jl9mfxcs7i7nbiw23yvl9z2-spdx-license-list-data-3.29.0-template \
  /nix/store/qfmfl4d1nksmrsqamb9r59x8c270fjw0-nix-init-0.3.6 \
  /nix/store/r8g43hhgjjs281pqzk4jb0y18g87iyss-spdx-license-list-data-3.29.0 \
  /nix/store/dqa4dswr8nfz999sk4iprf8qhz6hjxb3-nix-init-0.3.6 \
  /nix/store/h5712k3adlrfsdpa040pcwx2qbj535kx-spdx-license-list-data-3.29.0-json \
  /nix/store/idalmsi9n5r0r5j2sjrh9ggfgrhacbnc-spdx-license-list-data-3.29.0-rdfnt \
  /nix/store/41s2faczi4iwnsprkcdx7hddvijq25df-spdx-license-list-data-3.29.0-html \
  /nix/store/xk02k031vm797v9bj3s88r7d5sxj9zlw-platformio-6.2.0 \
  /nix/store/a0r7f1x76r5y9mwswda1nnl99gfbh3lq-platformio-6.2.0-dist \
  /nix/store/aj88n8hqy058lvvwyva6s62j84vwfg6m-nix-init-0.3.6 \
  /nix/store/czw70w12lmnh615dl6d5df9w58r8f9hh-spdx-license-list-data-3.29.0-rdfturtle \
  /nix/store/47km68lps6ygz37vh18dhqqci10dx0v6-spdx-license-list-data-3.29.0-text \
  /nix/store/15dgpnsvm3a7aya3rz3xks909pinv7s2-spdx-license-list-data-3.29.0-jsonld \
  /nix/store/5pf3kd3wz5i6lj7j7j2ii8qy3wbgajv1-platformio-6.2.0-udev \
  /nix/store/2z6mj23s2fnw1hg59lxqw1sbnsdhqwi5-spdx-license-list-data-3.29.0-rdfa \
  /nix/store/3r2p5napmr0szc2clxqc0rn8mfkp2by0-spdx-license-list-data-3.29.0-rdfxml
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- lixPackageSets.lix_2_94.nix-init

  :x: 1 package failed to build:

- esphome-device-builder

  :white_check_mark: 8 packages built:

- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init, lixPackageSets.stable.nix-init)
- meshtasticd
- esphome
- platformio (platformio-chrootenv)
- platformio-core
- spdx-license-list-data
- nix-init

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- lixPackageSets.lix_2_94.nix-init

  :white_check_mark: 9 packages built:

- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init, lixPackageSets.stable.nix-init)
- esphome
- nix-init
- platformio (platformio-chrootenv)
- platformio-core
- spdx-license-list-data
- meshtasticd
- esphome-device-builder

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- lixPackageSets.lix_2_94.nix-init

  :x: 2 packages failed to build:

- esphome
- esphome-device-builder

  :white_check_mark: 5 packages built:

- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init, lixPackageSets.stable.nix-init)
- nix-init
- platformio (platformio-core)
- spdx-license-list-data
