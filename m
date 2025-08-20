From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: dvdisaster-unofficial
Date: Wed, 20 Aug 2025 05:47:06 +0000
Message-ID: <435179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435179
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To replace the dvdisaster, which last update in 2022 and use gtk2 which is deprecated.


Info of dvdisaster-unofficial:
https://github.com/speed47/dvdisaster


>Unofficial version
>The last upstream version dates back to 2021, and can be found on the official website.
>This version is built on top of the latest upstream version, with the following notable enhancements:
>Added pre-defined sizes for BD-R Triple Layer (100GB), BD-R Quadruple Layer (128GB)
>Added an option to use more space for ECC on BD-R when using RS03 (--no-bdr-defect-management)
>Re-enabled adaptive reading for RS01 and RS02, and optionally for RS03 on user request (more on that below)
>Ability to strip an augmented image from its additional ECC-data
>**_A new CLI-only version, not depending on gtk (./configure --with-gui=no && make clean && make -j4)_**
>**_GUI codebase ported from gtk2 to gtk3 to ensure future-proofness_**
>Windows and macOS builds are supported again, those were dropped upstream a few versions back
>Non-regression tests on each code change, along with prebuilt binaries for Linux64, Windows32/64 and macOS, for both CLI and GUI versions
>Fixed a bunch of other (minor) quirks, a few (minor) bugs, added a couple other (minor) features


This unofficial one ported from gtk2 to gtk3.
The official dvdisaster (last update on 2022) is already in nixpkgs, but it use gtk2 which is end-of-life and will be removed https://github.com/NixOS/nixpkgs/issues/410814

The official one (as well as the unofficial) can now be build without GTK with flag `--with-gui=no` in the latest version "0.79.10".
https://dvdisaster.jcea.es/

Maybe the official one can be kept in this way.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435179
