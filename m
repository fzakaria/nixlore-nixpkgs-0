From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: 0-unstable-2026-05-18 -> 0-unstable-2026-10-02
Date: Fri, 30 Oct 2026 06:32:15 +0000
Message-ID: <575213.c6516556126@nixpkgs.nixlore.dev>
In-Reply-To: <575213@nixpkgs.nixlore.dev>
References: <575213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575213#issuecomment-6516556126
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575213`
Commit: [`410e97bd1101f05b4eb178c37d7d1bd7cb5eaf7e`](https://github.com/NixOS/nixpkgs/commit/410e97bd1101f05b4eb178c37d7d1bd7cb5eaf7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/410e97bd1101f05b4eb178c37d7d1bd7cb5eaf7e..pull/575213/head))
Merge: [`a83bff8415e413661c17ab5e4e613c011335c830`](https://github.com/NixOS/nixpkgs/commit/a83bff8415e413661c17ab5e4e613c011335c830)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41014423074/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nh7ib3rjfrzcn3cc3445kq083128dfaj-nextcloud-talk-desktop-2.3.3 \
  /nix/store/j2qhiqifzfs0fz1284jfqlj3qcnpsbfp-chromium-codecs-ffmpeg-extra-0-unstable-2026-08-25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pwqaqllxv15zn5r38sb1ml0fyqgqrvfw-chromium-codecs-ffmpeg-extra-0-unstable-2026-08-25
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- edhm-ui
- exodus

  :white_check_mark: 2 packages built:

- vivaldi-ffmpeg-codecs
- nextcloud-talk-desktop

---
### `aarch64-linux`

  :x: 1 package failed to build:

- exodus

  :white_check_mark: 1 package built:

- vivaldi-ffmpeg-codecs
