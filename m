From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-xcaplib: 2.0.2-unstable-2026-07-09 -> 2.0.3b-unstable-2026-10-18
Date: Sat, 24 Oct 2026 23:36:08 +0000
Message-ID: <577838.c6390948743@nixpkgs.nixlore.dev>
In-Reply-To: <577838@nixpkgs.nixlore.dev>
References: <577838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577838#issuecomment-6390948743
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577838`
Commit: [`85db34572631a09b92b149052f1ea9fd4aa8a6fc`](https://github.com/NixOS/nixpkgs/commit/85db34572631a09b92b149052f1ea9fd4aa8a6fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85db34572631a09b92b149052f1ea9fd4aa8a6fc..pull/577838/head))
Merge: [`2a599f2b5b02d6cb151b6c3e0261dc3f733ad764`](https://github.com/NixOS/nixpkgs/commit/2a599f2b5b02d6cb151b6c3e0261dc3f733ad764)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40142970155/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hvciqi65pzmvw2ag76sn86zmwphcf32p-sylkserver-6.6.0 \
  /nix/store/c1gxqnkpm30gqai5xar209sn37bdxk0j-python3.14-python3-xcaplib-2.0.3b-unstable-2026-10-18-dist \
  /nix/store/ky593kmwqrrai1vf5jamdjm5wx23z348-python3.13-python3-xcaplib-2.0.3b-unstable-2026-10-18 \
  /nix/store/6w38b7hc89dwpqwp9yqyhcn6804hmhkk-sylkserver-6.6.0-dist \
  /nix/store/f5kg5f53s3cmqv6zix5bylmdrfc5m1d3-blink-qt-7.1.3 \
  /nix/store/l69qs0jjd26p5jny4l633n6x9656xwyq-python3.14-python3-xcaplib-2.0.3b-unstable-2026-10-18 \
  /nix/store/x1pk7d7s21cad763gk6d7vvm8nic9xyl-python3.13-python3-xcaplib-2.0.3b-unstable-2026-10-18-dist \
  /nix/store/60ld5sg8nmi305dahpdbj1dwgccbimas-blink-qt-7.1.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3nqvdj9ffcfqynmqvn3lf60ynbddk7cm-python3.14-python3-xcaplib-2.0.3b-unstable-2026-10-18 \
  /nix/store/mf7g3jqj10381x9h3nzb0n01vjd2x3qy-sylkserver-6.6.0 \
  /nix/store/a1mafqx5378d9mzz3bczgzbjlv88c1v6-sylkserver-6.6.0-dist \
  /nix/store/7j6bg5z1ha94kxl5gpiwxml4qi1ya1mw-python3.13-python3-xcaplib-2.0.3b-unstable-2026-10-18 \
  /nix/store/l814pijc3vaynsc4v5xjysjyd8d8qj6v-blink-qt-7.1.3 \
  /nix/store/8yzh77rl8prfqcmwk8xyid5k0zp0m6ij-python3.14-python3-xcaplib-2.0.3b-unstable-2026-10-18-dist \
  /nix/store/mbxa7kwlj53kj8ypb0kwcliydfw7y5n5-blink-qt-7.1.3-dist \
  /nix/store/fsgljkcbdknkjydmdva0am6f2fqn7dyg-python3.13-python3-xcaplib-2.0.3b-unstable-2026-10-18-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kjfqlkhvpy6vdxjxwn5jrb7xmy8jy53m-python3.14-python3-xcaplib-2.0.3b-unstable-2026-10-18-dist \
  /nix/store/af1rdk84gmmip2i3i5222idicj4czs8p-python3.14-python3-xcaplib-2.0.3b-unstable-2026-10-18 \
  /nix/store/dkv0js2dj9mbbld2ka4z8am5a74i13w4-python3.13-python3-xcaplib-2.0.3b-unstable-2026-10-18 \
  /nix/store/6ivznmlvfxmz8h9sxxa7vzl84fzvbf2k-python3.13-python3-xcaplib-2.0.3b-unstable-2026-10-18-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python3-xcaplib
- python314Packages.python3-xcaplib
- sylkserver
- blink-qt

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.python3-xcaplib
- python313Packages.python3-xcaplib
- blink-qt
- sylkserver

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.python3-xcaplib
- python314Packages.python3-xcaplib
