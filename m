From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvrocks: 2.15.0 -> 2.16.0
Date: Mon, 22 Jun 2026 03:38:38 +0000
Message-ID: <534113.c4764473891@nixpkgs.nixlore.dev>
In-Reply-To: <534113@nixpkgs.nixlore.dev>
References: <534113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534113#issuecomment-4764473891
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534113`
Commit: [`ed5704a9aca3a245a3954f4a70138bc872fd8f68`](https://github.com/NixOS/nixpkgs/commit/ed5704a9aca3a245a3954f4a70138bc872fd8f68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed5704a9aca3a245a3954f4a70138bc872fd8f68..pull/534113/head))
Merge: [`a08800467e38098816120b87432da7e6e09c4bda`](https://github.com/NixOS/nixpkgs/commit/a08800467e38098816120b87432da7e6e09c4bda)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27927360823/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/cm6xp8y171lmpjxlpa8f71bykxmjsspd-prometheus-kvrocks-exporter-1.0.9 \
  /nix/store/zhc1risxl80vb76wd55n9g73vr9gqhpb-kvrocks-2.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/73hfvg3d9rzraxsx7vgvy3n3yx2y32q1-kvrocks-2.16.0 \
  /nix/store/cwf19cbvzgqwxnnnsis91digq33hr74v-prometheus-kvrocks-exporter-1.0.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/zlxdsh444agj1px3qjlhr6l6f7ci54w8-prometheus-kvrocks-exporter-1.0.9 \
  /nix/store/366m399yajyf8iwrnqag675gaf866v4k-kvrocks-2.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kvrocks
- prometheus-kvrocks-exporter

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kvrocks
- prometheus-kvrocks-exporter

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- kvrocks
- prometheus-kvrocks-exporter
