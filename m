From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv.test-suite: 1e05e30fd47f1544 -> bf7428801d4911f6
Date: Sat, 05 Dec 2026 04:46:03 +0000
Message-ID: <597784.c7432104498@nixpkgs.nixlore.dev>
In-Reply-To: <597784@nixpkgs.nixlore.dev>
References: <597784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597784#issuecomment-7432104498
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4e26157`](https://github.com/Defelo/nixpkgs-review-gha/commit/4e26157014bd1c69d0854dbf54c243ef717f5549))

Command: `nixpkgs-review pr 597784`
Commit: [`ed48b8b5c58340e894d998df5f095f2c633ffb5c`](https://github.com/NixOS/nixpkgs/commit/ed48b8b5c58340e894d998df5f095f2c633ffb5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed48b8b5c58340e894d998df5f095f2c633ffb5c..pull/597784/head))
Merge: [`144f525c4e085082c0e621dd8615b4cecd6d9e28`](https://github.com/NixOS/nixpkgs/commit/144f525c4e085082c0e621dd8615b4cecd6d9e28)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47478658991/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lc6fm7z2d52insl1161h427sy1nklii3-x86_64-36.1_r02.zip \
  /nix/store/9l8h1bm6x6pj1l9aqxkb6jp08ic9j9pj-arm64-v8a-37.2_signed_r01.zip \
  /nix/store/z7n4475pazkxpd88kbnhhmswklzk2pdv-arm64-v8a-34-ext9_r06.zip \
  /nix/store/xs330cgl4173nny00j2k7q3gviiy27p5-x86_64-36.1_playstore_r02.zip \
  /nix/store/9hd1fan4dl9l2z41pybxnjq9cj4zgaxx-arm64-v8a-35-ext15_playstore_r05.zip \
  /nix/store/a1y92zyp7igzl5xcnw14rkylw51pci1m-x86_64-35-ext15_playstore_r05.zip \
  /nix/store/wac5c5khryvh4l473vgn79vkafl1rpjc-android-ndk-r31-beta1-darwin.zip \
  /nix/store/8z8d6590azxjxib964lsd36f22kv584p-x86_64-34-ext9_playstore_r05.zip \
  /nix/store/3b3bgp414lilpnarqn73rwk205jkk0w0-commandlinetools-mac_arm64-17093898_latest.zip \
  /nix/store/8y04viypr4599pnzd6jcvcwgk1qawa86-arm64-v8a-34-ext9_playstore_r05.zip \
  /nix/store/247014skk0f3snjvmm9rr1bg5m6minxp-arm64-v8a-36.1_playstore_r02.zip \
  /nix/store/h52k5124lg5im82aihp9mzcjxzyr0gjl-build-tools_r38-rc1_macosx.zip \
  /nix/store/4rjjd3a2ism834z3bnpib654cmlfrvjr-x86_64-34-ext9_r06.zip \
  /nix/store/i1w4vbnq30h6rwx41bilp6r9zff2skwy-x86_64-37.2_signed_r01.zip \
  /nix/store/svs6xg5ksgyyhkrv3mh9n16fi55gnnd9-x86_64-35-ext15_r05.zip \
  /nix/store/zlwbin012kkha6ilxwcjb9cs3y4rcqzq-arm64-v8a-35-ext15_r05.zip \
  /nix/store/dzgp2qajqswr09inqj1yzrazh9gnibla-arm64-v8a-36.1_r02.zip
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- androidenv.test-suite

  :white_check_mark: 17 packages built:

- androidenv.androidPkgs.all.packages.build-tools.v38_0_0-rc1
- androidenv.androidPkgs.all.packages.cmdline-tools.v24_0
- androidenv.androidPkgs.all.packages.ndk.v31_0_16996043-rc1
- androidenv.androidPkgs.all.system-images.v34x.android-automotive-playstore.arm64-v8a
- androidenv.androidPkgs.all.system-images.v34x.android-automotive-playstore.x86_64
- androidenv.androidPkgs.all.system-images.v34x.android-automotive.arm64-v8a
- androidenv.androidPkgs.all.system-images.v34x.android-automotive.x86_64
- androidenv.androidPkgs.all.system-images.v35x.android-automotive-playstore.arm64-v8a
- androidenv.androidPkgs.all.system-images.v35x.android-automotive-playstore.x86_64
- androidenv.androidPkgs.all.system-images.v35x.android-automotive.arm64-v8a
- androidenv.androidPkgs.all.system-images.v35x.android-automotive.x86_64
- androidenv.androidPkgs.all.system-images.v36_1.android-automotive-playstore.arm64-v8a
- androidenv.androidPkgs.all.system-images.v36_1.android-automotive-playstore.x86_64
- androidenv.androidPkgs.all.system-images.v36_1.android-automotive.arm64-v8a
- androidenv.androidPkgs.all.system-images.v36_1.android-automotive.x86_64
- androidenv.androidPkgs.all.system-images.v37_2.android-wear-signed.arm64-v8a
- androidenv.androidPkgs.all.system-images.v37_2.android-wear-signed.x86_64
