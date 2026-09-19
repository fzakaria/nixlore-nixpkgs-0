From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvrocks: 2.16.0 -> 2.17.0
Date: Sat, 19 Sep 2026 12:45:28 +0000
Message-ID: <564902.c5741977556@nixpkgs.nixlore.dev>
In-Reply-To: <564902@nixpkgs.nixlore.dev>
References: <564902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564902#issuecomment-5741977556
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 564902 -a kvrocks.tests`
Commit: [`a067635c18a8a793774c9c5ae998f9a7321f8c14`](https://github.com/NixOS/nixpkgs/commit/a067635c18a8a793774c9c5ae998f9a7321f8c14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a067635c18a8a793774c9c5ae998f9a7321f8c14..pull/564902/head))
Merge: [`97d82b4ebdd44ba9fca26de9dafd5a1dfb71601d`](https://github.com/NixOS/nixpkgs/commit/97d82b4ebdd44ba9fca26de9dafd5a1dfb71601d)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/35442998683/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/c21n1qgay0ir9fg6ph5gmdn0kshd67gj-kvrocks-test-hook-test \
  /nix/store/qx11bxdfk81d56w686kjibzqc491n5pj-vm-test-run-kvrocks \
  /nix/store/170vkxxmqpjr51k84ipbiy8msf71adpi-kvrocks-2.17.0 \
  /nix/store/syys75gz8ii0y24b321hyl8sns727qvj-prometheus-kvrocks-exporter-1.0.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1ynwd0ih59yg8l41i31662rwga565ry9-prometheus-kvrocks-exporter-1.0.11 \
  /nix/store/bbn7zy3706c9dp4wmp1lc12ns96vswv1-kvrocks-test-hook-test \
  /nix/store/i4rrplgd4zfyf4i29g2hzgd55xy37w3l-kvrocks-2.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/6snvr1km3blyfczh5hxfj2jpr5dscrvc-prometheus-kvrocks-exporter-1.0.11 \
  /nix/store/vq7nhwplsjzsf76dd9g8lp0zr97ri6wf-kvrocks-2.17.0 \
  /nix/store/g8vpxw7slvl8mwnbx89hygd60fapnb4k-kvrocks-test-hook-test
```
---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- kvrocks.tests.hook
- kvrocks.tests.kvrocks

  :white_check_mark: 2 packages built:

- kvrocks
- prometheus-kvrocks-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- kvrocks.tests.hook

  :white_check_mark: 2 packages built:

- kvrocks
- prometheus-kvrocks-exporter

  :grey_question: 1 package not supported on this runner:

- kvrocks.tests.kvrocks

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 test built:

- kvrocks.tests.hook

  :white_check_mark: 2 packages built:

- kvrocks
- prometheus-kvrocks-exporter

  :grey_question: 1 package not supported on this runner:

- kvrocks.tests.kvrocks
