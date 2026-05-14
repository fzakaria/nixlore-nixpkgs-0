From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] firefox-beta-unwrapped: 150.0b9 -> 151.0b9
Date: Thu, 14 May 2026 16:19:01 +0000
Message-ID: <519695.c4452503257@nixpkgs.nixlore.dev>
In-Reply-To: <519695@nixpkgs.nixlore.dev>
References: <519695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519695#issuecomment-4452503257
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
applying patch /nix/store/kzcljshdb3irf6pm5xzn63ryrhmskxib-73cbb9ff0fdbf8b13f38d078ce01ef6ec0794f9c.patch
patching file build/moz.configure/toolchain.configure
Hunk #1 FAILED at 233.
1 out of 1 hunk FAILED -- saving rejects to file build/moz.configure/toolchain.configure.rej
patching file python/mozbuild/mozbuild/test/configure/macos_fake_sdk/SDKSettings.plist
Hunk #1 FAILED at 3.
1 out of 1 hunk FAILED -- saving rejects to file python/mozbuild/mozbuild/test/configure/macos_fake_sdk/SDKSettings.plist.rej
patching file taskcluster/kinds/openh264-plugin/kind.yml
Hunk #1 FAILED at 126.
Hunk #2 FAILED at 150.
2 out of 2 hunks FAILED -- saving rejects to file taskcluster/kinds/openh264-plugin/kind.yml.rej
patching file taskcluster/kinds/toolchain/macos-sdk.yml
Hunk #1 FAILED at 30.
1 out of 1 hunk FAILED -- saving rejects to file taskcluster/kinds/toolchain/macos-sdk.yml.rej
patching file taskcluster/kinds/toolchain/misc.yml
Hunk #1 FAILED at 256.
Hunk #2 FAILED at 292.
2 out of 2 hunks FAILED -- saving rejects to file taskcluster/kinds/toolchain/misc.yml.rej
patching file taskcluster/scripts/misc/build-cpython.sh
Hunk #1 FAILED at 37.
1 out of 1 hunk FAILED -- saving rejects to file taskcluster/scripts/misc/build-cpython.sh.rej
patching file taskcluster/scripts/misc/build-custom-car.sh
Hunk #1 FAILED at 60.
1 out of 1 hunk FAILED -- saving rejects to file taskcluster/scripts/misc/build-custom-car.sh.rej
patching file taskcluster/scripts/misc/build-geckodriver.sh
Hunk #1 FAILED at 25.
1 out of 1 hunk FAILED -- saving rejects to file taskcluster/scripts/misc/build-geckodriver.sh.rej
patching file taskcluster/scripts/misc/build-gn-macosx.sh
Hunk #1 FAILED at 5.
1 out of 1 hunk FAILED -- saving rejects to file taskcluster/scripts/misc/build-gn-macosx.sh.rej
patching file taskcluster/scripts/misc/build-llvm-common.sh
Hunk #1 FAILED at 39.
1 out of 1 hunk FAILED -- saving rejects to file taskcluster/scripts/misc/build-llvm-common.sh.rej
patching file taskcluster/scripts/misc/build-nasm.sh
Hunk #1 FAILED at 38.
1 out of 1 hunk FAILED -- saving rejects to file taskcluster/scripts/misc/build-nasm.sh.rej
patching file taskcluster/scripts/misc/build-pkgconf.sh
Hunk #1 FAILED at 21.
1 out of 1 hunk FAILED -- saving rejects to file taskcluster/scripts/misc/build-pkgconf.sh.rej
patching file taskcluster/scripts/misc/build-rust-based-toolchain.sh
Hunk #1 FAILED at 42.
1 out of 1 hunk FAILED -- saving rejects to file taskcluster/scripts/misc/build-rust-based-toolchain.sh.rej
can't find file to patch at input line 216
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|reverted:
|--- b/testing/mozharness/configs/openh264/macosx64-aarch64.py
|+++ a/testing/mozharness/configs/openh264/macosx64-aarch64.py
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
can't find file to patch at input line 236
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|reverted:
|--- b/testing/mozharness/configs/openh264/macosx64.py
|+++ a/testing/mozharness/configs/openh264/macosx64.py
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
```
