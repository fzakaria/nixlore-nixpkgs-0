From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cimg: 3.7.6 -> 4.0.8
Date: Sun, 25 Oct 2026 14:07:26 +0000
Message-ID: <538292.c6398653945@nixpkgs.nixlore.dev>
In-Reply-To: <538292@nixpkgs.nixlore.dev>
References: <538292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538292#issuecomment-6398653945
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 538292`
Commit: [`4ae22f2414fa7f1cdee66f2846eaf173723893f0`](https://github.com/NixOS/nixpkgs/commit/4ae22f2414fa7f1cdee66f2846eaf173723893f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ae22f2414fa7f1cdee66f2846eaf173723893f0..pull/538292/head))
Merge: [`e802972c7a555840a71af59fe74ea57f8ac984d9`](https://github.com/NixOS/nixpkgs/commit/e802972c7a555840a71af59fe74ea57f8ac984d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40187785747/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkjd7lv9dxm4bijzq748ad3q3s3pjykc-imgcat-2.6.0 \
  /nix/store/589jag3kq72x1a2xqaklm0b06kx20yn9-openroad-26Q2 \
  /nix/store/2jjgrgplhpq5nny9pgidc1c1asf9h764-linuxdeploy-plugin-qt-0-unstable-2026-03-07 \
  /nix/store/0rwlldnfxid7fzxaj57pfqxrnxvmyfb0-pHash-0.9.6 \
  /nix/store/wr1p7j3skfn7p0wj1fwjqwrlmxig9v8n-linuxdeploy-0-unstable-2026-04-12 \
  /nix/store/y4h285jv7nwhvmv58j29wa9nkdhwdlnd-cimg-4.0.6-doc \
  /nix/store/xqr7jqzlz2661hdpqsaz11afbkzdkqj5-cimg-4.0.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wk4kb0gxavssbg86byi66vzm1148wa8k-openroad-26Q2 \
  /nix/store/fpgpfiz01xw2ka7bilvjzl93wj2kbdfr-imgcat-2.6.0 \
  /nix/store/iliibf7d6ydnjd8ir0s6b3659nx67swb-pHash-0.9.6 \
  /nix/store/s9i7akki2ia7hqd4r6c7zsmfi5402pl0-linuxdeploy-plugin-qt-0-unstable-2026-03-07 \
  /nix/store/6jpy1612f142n5vyq0vjy3rp19pdqgmy-cimg-4.0.6 \
  /nix/store/j8am7k1ia940zz1d9k6bgzznmivx9nja-cimg-4.0.6-doc \
  /nix/store/80cl7k12zv1zzzgi80zbgyhgf9h8nfbx-linuxdeploy-0-unstable-2026-04-12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gi4n26n64mmyyklx3d8g4nxswq6z5cpy-cimg-4.0.6-doc \
  /nix/store/b1373cxj78hqqdmg9n91n3g7mb33ix4v-imgcat-2.6.0 \
  /nix/store/v0m0sbk0clp59s683il966jszpjwdlnf-cimg-4.0.6
```
---
### `x86_64-linux`

  :x: 9 packages failed to build:

- ansel
- gimpPlugins.gmic
- gmic
- gimp-with-plugins
- gmic-qt
- darktable
- photoview
- librelane
- photoprism

  :white_check_mark: 6 packages built:

- cimg
- imgcat
- linuxdeploy
- linuxdeploy-plugin-qt
- openroad
- phash

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- ansel
- gimp-with-plugins
- gmic
- gmic-qt
- gimpPlugins.gmic
- darktable
- photoview
- librelane
- photoprism

  :white_check_mark: 6 packages built:

- cimg
- imgcat
- linuxdeploy
- linuxdeploy-plugin-qt
- openroad
- phash

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- darktable
- gmic
- gmic-qt
- openroad
- phash

  :white_check_mark: 2 packages built:

- cimg
- imgcat
