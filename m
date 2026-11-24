From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.adafruit-platformdetect: 3.90.0 -> 3.91.0
Date: Tue, 24 Nov 2026 04:17:24 +0000
Message-ID: <592400.c7121882432@nixpkgs.nixlore.dev>
In-Reply-To: <592400@nixpkgs.nixlore.dev>
References: <592400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592400#issuecomment-7121882432
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592400`
Commit: [`a462447518de8c7404e811c4173a6162a1c50a94`](https://github.com/NixOS/nixpkgs/commit/a462447518de8c7404e811c4173a6162a1c50a94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a462447518de8c7404e811c4173a6162a1c50a94..pull/592400/head))
Merge: [`439850f1575972e190d696ccd20efce2b299b1f6`](https://github.com/NixOS/nixpkgs/commit/439850f1575972e190d696ccd20efce2b299b1f6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45324873834/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6amf0qyjnkswm3hq906xnfip5jzjhr7b-python3.13-adafruit-platformdetect-3.91.0 \
  /nix/store/a4dy7z7nimmdwj3vmp6zzb9ybji40f1w-python3.14-adafruit-platformdetect-3.91.0 \
  /nix/store/7hc1b0iqqw98vrx4p3innq5m93jmjn8v-python3.13-adafruit-platformdetect-3.91.0-dist \
  /nix/store/51zp07w0ri76lcpbfk8v51jn95c8nrki-python3.14-adafruit-platformdetect-3.91.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jsiasikq620qi8fh4bw68rdg9mfixnz5-python3.13-adafruit-platformdetect-3.91.0-dist \
  /nix/store/c62mj6ldrq4kv1ca7w5idmg83v4h0382-python3.14-adafruit-platformdetect-3.91.0-dist \
  /nix/store/k3r0qy8lsnsk1wvl4c5wmj537nka1rcv-python3.13-adafruit-platformdetect-3.91.0 \
  /nix/store/y5k9mrcpwklp8jsfr8g87qdnqqip6w0f-python3.14-adafruit-platformdetect-3.91.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k4cnvsar9z6hw6ckp48srdmx11bg6p6p-python3.14-adafruit-platformdetect-3.91.0-dist \
  /nix/store/lhjfpdfkf07293k1iix9ayh06f7yflai-python3.13-adafruit-platformdetect-3.91.0-dist \
  /nix/store/cvc28lwswchdd3663qz1zdh7fb8wpl8c-python3.14-adafruit-platformdetect-3.91.0 \
  /nix/store/s842z6kizz72ins8j917pds70llkgah6-python3.13-adafruit-platformdetect-3.91.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.adafruit-platformdetect
- python313Packages.adafruit-platformdetect

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.adafruit-platformdetect
- python314Packages.adafruit-platformdetect

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.adafruit-platformdetect
- python314Packages.adafruit-platformdetect
