From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frida-python: 17.19.0 -> 17.26.2
Date: Sat, 31 Oct 2026 06:43:15 +0000
Message-ID: <571436.c6540215152@nixpkgs.nixlore.dev>
In-Reply-To: <571436@nixpkgs.nixlore.dev>
References: <571436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571436#issuecomment-6540215152
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 571436`
Commit: [`f4d0f49a1bb485435e98d1114024ebc693d19590`](https://github.com/NixOS/nixpkgs/commit/f4d0f49a1bb485435e98d1114024ebc693d19590) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4d0f49a1bb485435e98d1114024ebc693d19590..pull/571436/head))
Merge: [`8e5ae2e70102e9fc9a320bd242103fe6bb65b0c4`](https://github.com/NixOS/nixpkgs/commit/8e5ae2e70102e9fc9a320bd242103fe6bb65b0c4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41173937555/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q8hlg8wd7faazqdy1w0cic8grkw5nhnf-python3.14-frida-python-17.25.0-dist \
  /nix/store/g1l66x3g9x60waw04v503kzfys808x1i-jnitrace-3.3.1 \
  /nix/store/ykpy66b45zlhxvmw2fl0xnwmk5rbm5xc-jnitrace-3.3.1-dist \
  /nix/store/5s1i928aj1js6vvh92skdd8n0azagfv7-frida-tools-14.11.0 \
  /nix/store/r44aclvlr24a9n09frf45rk72n8wjg2p-python3.13-frida-python-17.25.0-dist \
  /nix/store/ypvyy4yzvif7ggccd7z1jfa4253irhfq-frida-tools-14.11.0-dist \
  /nix/store/3dn2qadsvm6fv2qzlpgrzp6yrhc3bdgk-python3.13-frida-python-17.25.0 \
  /nix/store/8qi7lfdmqk5zc1aiqd8kznqsi2vssaag-python3.14-frida-python-17.25.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b918ww7vs8flxvp7xy0fbbwys90vxwfj-python3.13-frida-python-17.25.0-dist \
  /nix/store/r00f91755qwh3h1hz96p3ky0dbif118m-jnitrace-3.3.1-dist \
  /nix/store/7vfvp9xafs91s1m71d8pxzz3gvx0aqq9-frida-tools-14.11.0 \
  /nix/store/0lzpgn7a92n10lrhzkgkmrg1h6l32vwq-jnitrace-3.3.1 \
  /nix/store/10s65bryyainajc8c1q96r86isd8jqhn-python3.14-frida-python-17.25.0 \
  /nix/store/1hq0zdmsrqih0n2pjamcb35rxavpf93w-python3.14-frida-python-17.25.0-dist \
  /nix/store/a7gjx0v94gbgk8d897y4y3i06rl9xz7x-frida-tools-14.11.0-dist \
  /nix/store/fnk90i11qp3kyqw8rx00k5slhji86bbn-python3.13-frida-python-17.25.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n52026nxw6g71rbsaqsa26v6jbbghbpr-python3.13-frida-python-17.25.0 \
  /nix/store/pq9ghyrsnizy014d2i9ak6833962f5gq-frida-tools-14.11.0-dist \
  /nix/store/j97r6wxgb401jdldcgkz3na10qd3lkv4-python3.13-frida-python-17.25.0-dist \
  /nix/store/vyql4wawc4pqwr9cw9qgk0z8xxxc5agc-jnitrace-3.3.1-dist \
  /nix/store/80hdinif17qphl7mfiwikk3iknc0shkl-frida-tools-14.11.0 \
  /nix/store/7km3i6i67gqhmfxxnglkkdb4ih1wa85h-jnitrace-3.3.1 \
  /nix/store/rs4qgyn5gsqnaijgz17qc33rpzvb6c55-python3.14-frida-python-17.25.0-dist \
  /nix/store/91ajxl35yl7z8rjwxsz3mi0nm5khks7f-python3.14-frida-python-17.25.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- mobsf

  :white_check_mark: 4 packages built:

- jnitrace
- python313Packages.frida-python
- python314Packages.frida-python
- frida-tools

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mobsf

  :white_check_mark: 4 packages built:

- jnitrace
- python313Packages.frida-python
- python314Packages.frida-python
- frida-tools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- frida-tools
- jnitrace
- python313Packages.frida-python
- python314Packages.frida-python
