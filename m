From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] treefmt: sha256 -> hash for fetchFromGitLab
Date: Sun, 04 Oct 2026 02:18:40 +0000
Message-ID: <570023.patch.a0403b0c0be5@nixpkgs.nixlore.dev>
In-Reply-To: <570023@nixpkgs.nixlore.dev>
References: <570023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570023/commits/a0403b0c0be5a722d8484e8d49ace41f6f6af963
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/kakoune/plugins/overrides.nix       | 4 ++--
 pkgs/applications/editors/neovim/tests/default.nix            | 2 +-
 .../instant-messengers/linphone/bc-decaf/default.nix          | 2 +-
 .../instant-messengers/linphone/bc-ispell/default.nix         | 2 +-
 .../instant-messengers/linphone/bc-mbedtls/default.nix        | 2 +-
 .../instant-messengers/linphone/bc-soci/default.nix           | 2 +-
 .../instant-messengers/linphone/bc-zxing-cpp/default.nix      | 2 +-
 .../pidgin/pidgin-plugins/purple-mm-sms/default.nix           | 2 +-
 pkgs/applications/office/paperwork/src.nix                    | 4 ++--
 pkgs/by-name/ap/apk-tools/package.nix                         | 2 +-
 pkgs/by-name/ar/aribb25/package.nix                           | 2 +-
 pkgs/by-name/bc/bcg729/package.nix                            | 2 +-
 pkgs/by-name/bu/bubblemail/package.nix                        | 2 +-
 pkgs/by-name/ck/ckbcomp/package.nix                           | 2 +-
 pkgs/by-name/co/comixcursors/package.nix                      | 2 +-
 pkgs/by-name/cu/cutecom/package.nix                           | 2 +-
 pkgs/by-name/de/debian-goodies/package.nix                    | 2 +-
 pkgs/by-name/en/endeavour/package.nix                         | 2 +-
 pkgs/by-name/en/entangle/package.nix                          | 2 +-
 pkgs/by-name/ev/evtest/package.nix                            | 2 +-
 pkgs/by-name/fp/fprintd-tod/package.nix                       | 2 +-
 pkgs/by-name/gc/gcolor3/package.nix                           | 2 +-
 pkgs/by-name/gd/gdmap/package.nix                             | 2 +-
 pkgs/by-name/gf/gf2x/package.nix                              | 2 +-
 pkgs/by-name/gn/gnome-desktop-testing/package.nix             | 2 +-
 pkgs/by-name/gn/gnome-firmware/package.nix                    | 2 +-
 pkgs/by-name/gt/gtk-mac-integration/package.nix               | 2 +-
 pkgs/by-name/gt/gtkglext/package.nix                          | 2 +-
 pkgs/by-name/ha/hammer/package.nix                            | 2 +-
 pkgs/by-name/ha/hash-identifier/package.nix                   | 2 +-
 pkgs/by-name/ic/icmake/package.nix                            | 2 +-
 pkgs/by-name/ir/irker/package.nix                             | 2 +-
 pkgs/by-name/ju/jumpnbump/package.nix                         | 2 +-
 pkgs/by-name/li/libdmapsharing/package.nix                    | 2 +-
 pkgs/by-name/li/libfprint-2-tod1-vfs0090/package.nix          | 2 +-
 pkgs/by-name/li/libglvnd/package.nix                          | 2 +-
 pkgs/by-name/li/libhandy_0/package.nix                        | 2 +-
 pkgs/by-name/li/libinsane/package.nix                         | 2 +-
 pkgs/by-name/li/libqrtr-glib/package.nix                      | 2 +-
 pkgs/by-name/li/libvdwxc/package.nix                          | 2 +-
 pkgs/by-name/lm/lmdb/package.nix                              | 2 +-
 pkgs/by-name/lu/lugaru/package.nix                            | 2 +-
 pkgs/by-name/me/meek/package.nix                              | 2 +-
 pkgs/by-name/mi/michabo/package.nix                           | 2 +-
 pkgs/by-name/mi/minicom/package.nix                           | 2 +-
 pkgs/by-name/mm/mmixware/package.nix                          | 2 +-
 pkgs/by-name/mo/monado-vulkan-layers/package.nix              | 2 +-
 pkgs/by-name/mo/moserial/package.nix                          | 2 +-
 pkgs/by-name/mp/mpfi/package.nix                              | 2 +-
 pkgs/by-name/ne/nemo-qml-plugin-dbus/package.nix              | 2 +-
 pkgs/by-name/ne/networkmanager-iodine/package.nix             | 2 +-
 pkgs/by-name/oc/octoprint/plugins.nix                         | 2 +-
 pkgs/by-name/on/onioncircuits/package.nix                     | 2 +-
 pkgs/by-name/os/os-prober/package.nix                         | 2 +-
 pkgs/by-name/os/osmctools/package.nix                         | 2 +-
 pkgs/by-name/po/poly2tri-c/package.nix                        | 2 +-
 pkgs/by-name/qp/qpwgraph/package.nix                          | 2 +-
 pkgs/by-name/qt/qtemu/package.nix                             | 2 +-
 pkgs/by-name/ri/riseup-vpn/package.nix                        | 2 +-
 pkgs/by-name/ro/rofi-pulse-select/package.nix                 | 2 +-
 pkgs/by-name/ro/rofi-vpn/package.nix                          | 2 +-
 pkgs/by-name/se/sensible-utils/package.nix                    | 2 +-
 pkgs/by-name/sh/shntool/package.nix                           | 2 +-
 pkgs/by-name/si/signing-party/package.nix                     | 2 +-
 pkgs/by-name/si/simgrid/package.nix                           | 2 +-
 pkgs/by-name/sn/snowflake/package.nix                         | 2 +-
 pkgs/by-name/sp/spectre-cli/package.nix                       | 2 +-
 pkgs/by-name/ur/urn/package.nix                               | 2 +-
 pkgs/by-name/us/usbredir/package.nix                          | 2 +-
 pkgs/by-name/wa/waffle/package.nix                            | 2 +-
 pkgs/by-name/wp/wp4nix/package.nix                            | 2 +-
 pkgs/by-name/x1/x11spice/package.nix                          | 2 +-
 pkgs/by-name/xe/xedit/package.nix                             | 2 +-
 pkgs/by-name/xi/xidlehook/package.nix                         | 2 +-
 pkgs/by-name/xm/xmagnify/package.nix                          | 2 +-
 pkgs/by-name/xr/xrgears/package.nix                           | 2 +-
 pkgs/by-name/xt/xteddy/package.nix                            | 2 +-
 pkgs/by-name/xt/xtrace/package.nix                            | 2 +-
 pkgs/by-name/ze/zeitgeist/package.nix                         | 2 +-
 pkgs/development/idris-modules/graphviz.nix                   | 2 +-
 pkgs/development/libraries/kquickimageedit/default.nix        | 2 +-
 pkgs/development/libraries/wlroots/protocols.nix              | 2 +-
 pkgs/development/ocaml-modules/bls12-381/gen.nix              | 2 +-
 pkgs/development/ocaml-modules/bz2/default.nix                | 2 +-
 pkgs/development/ocaml-modules/ocaml-libvirt/default.nix      | 2 +-
 .../development/perl-modules/strip-nondeterminism/default.nix | 2 +-
 pkgs/development/python-modules/debts/default.nix             | 2 +-
 pkgs/os-specific/linux/busybox/default.nix                    | 2 +-
 pkgs/tools/package-management/akku/akku.nix                   | 2 +-
 89 files changed, 91 insertions(+), 91 deletions(-)

diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
index 71537c1f51ac..5a73d24fb21a 100644
--- a/pkgs/applications/editors/kakoune/plugins/overrides.nix
+++ b/pkgs/applications/editors/kakoune/plugins/overrides.nix
@@ -27,7 +27,7 @@ self: super: {
       owner = "FlyingWombat";
       repo = "case.kak";
       rev = "6f1511820aa3abfa118e0f856118adc8113e2185";
-      sha256 = "002njrlwgakqgp74wivbppr9qyn57dn4n5bxkr6k6nglk9qndwdp";
+      hash = "sha256-t/FmcZr0WTNNnn0VS2w7xXqc8r1rR07OfXiqx2mWVgA=";
     };
     meta.homepage = "https://gitlab.com/FlyingWombat/case.kak";
   };
@@ -131,7 +131,7 @@ self: super: {
       owner = "Screwtapello";
       repo = "kakoune-state-save";
       rev = "ab7c0c765326a4a80af78857469ee8c80814c52a";
-      sha256 = "AAOCG0TY3G188NnkkwMCSbkkNe487F4gwiFWwG9Yo+A=";
+      hash = "sha256-AAOCG0TY3G188NnkkwMCSbkkNe487F4gwiFWwG9Yo+A=";
     };
 
     meta = {
diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index c17957ffbe3a..d867a4d87985 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -79,7 +79,7 @@ let
     owner = "rycee";
     repo = "nmt";
     rev = "d2cc8c1042b1c2511f68f40e2790a8c0e29eeb42";
-    sha256 = "1ykcvyx82nhdq167kbnpgwkgjib8ii7c92y3427v986n2s5lsskc";
+    hash = "sha256-bGpNixbWoLSPIMOLxE6MaEX5Jn/XrnlMwA1agbrfbPo=";
   };
 
   /*
diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix
index b873fc0aea1a..ce3e268862a7 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
     owner = "public/external";
     repo = "decaf";
     rev = "e5cc6240690d3ffdfcbdb1e4e851954b789cd5d9";
-    sha256 = "sha256-4oZtpdelyKbd2k4LAhtsLkL5Y84C1Qb02fpVywYorr8=";
+    hash = "sha256-4oZtpdelyKbd2k4LAhtsLkL5Y84C1Qb02fpVywYorr8=";
   };
 
   # Do not build static libraries and do not enable -Werror
diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
index d03f01d4957a..b0f5cfd70dc2 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "public/external";
     repo = "ispell";
     rev = "05574fe160222c3d0b6283c1433c9b087271fad1";
-    sha256 = "sha256-YoRLiMjk2BxoI27xc2nzucxfHV9UbouFRSECb3RdHGo=";
+    hash = "sha256-YoRLiMjk2BxoI27xc2nzucxfHV9UbouFRSECb3RdHGo=";
   };
 
   patches = [
diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
index 9172f6a0519c..28b5858e8f15 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     group = "BC";
     owner = "public/external";
     repo = "mbedtls";
-    sha256 = "sha256-jQpRn2F21sPKKAiaqsUvaKyuR80AnedG/hAyiNamKjc=";
+    hash = "sha256-jQpRn2F21sPKKAiaqsUvaKyuR80AnedG/hAyiNamKjc=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix
index cbac097deeda..1cd3079cf223 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
     owner = "public/external";
     repo = "soci";
     rev = "3a9c79088212941d0175c22cd2da8fe1bdd639df";
-    sha256 = "sha256-7aSTFD4yk1i6c9cEGqdo/eJtuqoOUZUTJlZijgjuYpM=";
+    hash = "sha256-7aSTFD4yk1i6c9cEGqdo/eJtuqoOUZUTJlZijgjuYpM=";
   };
 
   patches = [
diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-zxing-cpp/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-zxing-cpp/default.nix
index b68d3ac8fa08..53ba16430046 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-zxing-cpp/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-zxing-cpp/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "public/external";
     repo = "zxing-cpp";
     rev = "722123ad0cadee0e4c313f80eac5162a9f8d7d73";
-    sha256 = "sha256-GhrrIk2Kph6H5qs0g01b98F1Xzh/6vCS3+p+q0mhqcQ=";
+    hash = "sha256-GhrrIk2Kph6H5qs0g01b98F1Xzh/6vCS3+p+q0mhqcQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-mm-sms/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-mm-sms/default.nix
index 460b5a0963e8..00672b9f1ff6 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-mm-sms/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-mm-sms/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     owner = "Librem5";
     repo = "purple-mm-sms";
     rev = "v${version}";
-    sha256 = "0917gjig35hmi6isqb62vhxd3lkc2nwdn13ym2gvzgcjfgjzjajr";
+    hash = "sha256-WSr55XOSvb+fqH4E27gVbNLROtzCLKyjiRWW8aJ8JyQ=";
   };
 
   makeFlags = [
diff --git a/pkgs/applications/office/paperwork/src.nix b/pkgs/applications/office/paperwork/src.nix
index 6418a53dfe41..87b016c6443f 100644
--- a/pkgs/applications/office/paperwork/src.nix
+++ b/pkgs/applications/office/paperwork/src.nix
@@ -15,7 +15,7 @@ rec {
       group = "World";
       owner = "OpenPaperwork";
       rev = version;
-      sha256 = "sha256-PRh0ohmPLwpM76qYfbExFqq4OK6Hm0fbdzrjXungSoY=";
+      hash = "sha256-PRh0ohmPLwpM76qYfbExFqq4OK6Hm0fbdzrjXungSoY=";
     };
     patches = [
       # fix installing translations
@@ -43,7 +43,7 @@ rec {
     owner = "OpenPaperwork";
     # https://gitlab.gnome.org/World/OpenPaperwork/paperwork/-/blob/master/paperwork-gtk/src/paperwork_gtk/model/help/screenshot.sh see TEST_DOCS_TAG
     rev = "2.1";
-    sha256 = "0m79fgc1ycsj0q0alqgr0axn16klz1sfs2km1h83zn3kysqcs6xr";
+    hash = "sha256-uRvNsPZz2D8QDHUK7XT4dJpguwL5YaoABlIzH9hz6VQ=";
   };
 
 }
diff --git a/pkgs/by-name/ap/apk-tools/package.nix b/pkgs/by-name/ap/apk-tools/package.nix
index bc2c37893d03..9307ba46c8e1 100644
--- a/pkgs/by-name/ap/apk-tools/package.nix
+++ b/pkgs/by-name/ap/apk-tools/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "alpine";
     repo = "apk-tools";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-iuJFgsn4yfQYqichMVhnOHFYj+5xPZYnXaCW0ZkKbRU=";
+    hash = "sha256-iuJFgsn4yfQYqichMVhnOHFYj+5xPZYnXaCW0ZkKbRU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ar/aribb25/package.nix b/pkgs/by-name/ar/aribb25/package.nix
index 1ed554b00be6..e8d2a236eb72 100644
--- a/pkgs/by-name/ar/aribb25/package.nix
+++ b/pkgs/by-name/ar/aribb25/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
     repo = "aribb25";
     # tag = version; FIXME: uncomment in next release
     rev = "c14938692b313b5ba953543fd94fd1cad0eeef18"; # 0.2.7 with build fixes
-    sha256 = "1kb9crfqib0npiyjk4zb63zqlzbhqm35nz8nafsvdjd71qbd2amp";
+    hash = "sha256-tyrRFg6nyba1UxZ9W0bFcH2K/zDrkyl9vBasiF1mac0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/bc/bcg729/package.nix b/pkgs/by-name/bc/bcg729/package.nix
index b1d630502e8a..fbc05e5952c2 100644
--- a/pkgs/by-name/bc/bcg729/package.nix
+++ b/pkgs/by-name/bc/bcg729/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     group = "BC";
     repo = "bcg729";
     tag = finalAttrs.version;
-    sha256 = "1hal6b3w6f8y5r1wa0xzj8sj2jjndypaxyw62q50p63garp2h739";
+    hash = "sha256-aRwoblZvmAsKFob7rq5vVkohNZK/A8VDLh45w8cyVME=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/by-name/bu/bubblemail/package.nix b/pkgs/by-name/bu/bubblemail/package.nix
index efc2576b5710..f6d948997644 100644
--- a/pkgs/by-name/bu/bubblemail/package.nix
+++ b/pkgs/by-name/bu/bubblemail/package.nix
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "razer";
     repo = "bubblemail";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-eXEFBLo7CbLRlnI2nr7qWAdLUKe6PLQJ78Ho8MP9ShY=";
+    hash = "sha256-eXEFBLo7CbLRlnI2nr7qWAdLUKe6PLQJ78Ho8MP9ShY=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/ck/ckbcomp/package.nix b/pkgs/by-name/ck/ckbcomp/package.nix
index 124e3dff2dca..9c346c5fd636 100644
--- a/pkgs/by-name/ck/ckbcomp/package.nix
+++ b/pkgs/by-name/ck/ckbcomp/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "installer-team";
     repo = "console-setup";
     rev = finalAttrs.version;
-    sha256 = "sha256-5PV1Mbg7ZGQsotwnBVz8DI77Y8ULCnoTANqBLlP3YrE=";
+    hash = "sha256-5PV1Mbg7ZGQsotwnBVz8DI77Y8ULCnoTANqBLlP3YrE=";
   };
 
   buildInputs = [ perl ];
diff --git a/pkgs/by-name/co/comixcursors/package.nix b/pkgs/by-name/co/comixcursors/package.nix
index 1a0b6e9a546e..7d504ead0a4c 100644
--- a/pkgs/by-name/co/comixcursors/package.nix
+++ b/pkgs/by-name/co/comixcursors/package.nix
@@ -52,7 +52,7 @@ stdenvNoCC.mkDerivation rec {
     repo = "comixcursors";
     # https://gitlab.com/limitland/comixcursors/-/issues/3
     rev = "8c327c8514ab3a352583605c1ddcb7eb3d1d302b";
-    sha256 = "0bpxqw4izj7m0zb9lnxnmsjicfw60ppkdyv5nwrrz4x865wb296a";
+    hash = "sha256-yiSxeDGok58zt2X7Nu8FhjsWpa62W5rWB/XIHwnH/S4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/cu/cutecom/package.nix b/pkgs/by-name/cu/cutecom/package.nix
index 969ab97b2451..faa0bea5dafb 100644
--- a/pkgs/by-name/cu/cutecom/package.nix
+++ b/pkgs/by-name/cu/cutecom/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cutecom";
     repo = "cutecom";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-Co0bUW7klSPf1VfBt7oT2DlQmf6CLELS0oapIyjpx8w=";
+    hash = "sha256-Co0bUW7klSPf1VfBt7oT2DlQmf6CLELS0oapIyjpx8w=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/de/debian-goodies/package.nix b/pkgs/by-name/de/debian-goodies/package.nix
index 2e4ed623ac4a..d5c51ddefbfd 100644
--- a/pkgs/by-name/de/debian-goodies/package.nix
+++ b/pkgs/by-name/de/debian-goodies/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "debian";
     repo = "debian-goodies";
     tag = "debian/${finalAttrs.version}";
-    sha256 = "sha256-KPPRxYmCEYwlUAR29tc8w4rerXpswO/rbpEjXPoDV4Q=";
+    hash = "sha256-KPPRxYmCEYwlUAR29tc8w4rerXpswO/rbpEjXPoDV4Q=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/en/endeavour/package.nix b/pkgs/by-name/en/endeavour/package.nix
index a42b5119e33c..a3d9d79ba562 100644
--- a/pkgs/by-name/en/endeavour/package.nix
+++ b/pkgs/by-name/en/endeavour/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "World";
     repo = "Endeavour";
     rev = finalAttrs.version;
-    sha256 = "sha256-1mCTw+nJ1w7RdCXfPCO31t1aYOq9Bki3EaXsHiiveD0=";
+    hash = "sha256-1mCTw+nJ1w7RdCXfPCO31t1aYOq9Bki3EaXsHiiveD0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/en/entangle/package.nix b/pkgs/by-name/en/entangle/package.nix
index 407222cbbc0a..bc3bd580cc2d 100644
--- a/pkgs/by-name/en/entangle/package.nix
+++ b/pkgs/by-name/en/entangle/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "entangle";
     repo = "entangle";
     tag = "v${finalAttrs.version}";
-    sha256 = "hz2WSDOjriQSavFlDT+35x1X5MeInq80ZrSP1WR/td0=";
+    hash = "sha256-hz2WSDOjriQSavFlDT+35x1X5MeInq80ZrSP1WR/td0=";
   };
 
   patches = [
diff --git a/pkgs/by-name/ev/evtest/package.nix b/pkgs/by-name/ev/evtest/package.nix
index deb874269d2c..5dd4f0958ded 100644
--- a/pkgs/by-name/ev/evtest/package.nix
+++ b/pkgs/by-name/ev/evtest/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libevdev";
     repo = "evtest";
     tag = "evtest-${finalAttrs.version}";
-    sha256 = "sha256-M7AGcHklErfRIOu64+OU397OFuqkAn4dqZxx7sDfklc=";
+    hash = "sha256-M7AGcHklErfRIOu64+OU397OFuqkAn4dqZxx7sDfklc=";
   };
 
   meta = {
diff --git a/pkgs/by-name/fp/fprintd-tod/package.nix b/pkgs/by-name/fp/fprintd-tod/package.nix
index 161f94bfd38c..5057fa3b598c 100644
--- a/pkgs/by-name/fp/fprintd-tod/package.nix
+++ b/pkgs/by-name/fp/fprintd-tod/package.nix
@@ -21,7 +21,7 @@
       owner = "libfprint";
       repo = "fprintd";
       rev = "v${finalAttrs.version}";
-      sha256 = "sha256-rOTVThHOY/Q2IIu2RGiv26UE2V/JFfWWnfKZQfKl5Mg=";
+      hash = "sha256-rOTVThHOY/Q2IIu2RGiv26UE2V/JFfWWnfKZQfKl5Mg=";
     };
 
     nativeBuildInputs = previousAttrs.nativeBuildInputs or [ ] ++ [
diff --git a/pkgs/by-name/gc/gcolor3/package.nix b/pkgs/by-name/gc/gcolor3/package.nix
index f5d59f37624e..a6cfe162c532 100644
--- a/pkgs/by-name/gc/gcolor3/package.nix
+++ b/pkgs/by-name/gc/gcolor3/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "World";
     repo = "gcolor3";
     rev = "v${finalAttrs.version}";
-    sha256 = "rHIAjk2m3Lkz11obgNZaapa1Zr2GDH7XzgzuAJmq+MU=";
+    hash = "sha256-rHIAjk2m3Lkz11obgNZaapa1Zr2GDH7XzgzuAJmq+MU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gd/gdmap/package.nix b/pkgs/by-name/gd/gdmap/package.nix
index a2c1dc06280a..d74a1ac967c2 100644
--- a/pkgs/by-name/gd/gdmap/package.nix
+++ b/pkgs/by-name/gd/gdmap/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
     owner = "sjohannes";
     repo = "gdmap";
     tag = "v1.4.0";
-    sha256 = "sha256-yqrlxmMxtcJqUe9xgs01d1AAc2gkPBPsQbzQfffZET0=";
+    hash = "sha256-yqrlxmMxtcJqUe9xgs01d1AAc2gkPBPsQbzQfffZET0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gf/gf2x/package.nix b/pkgs/by-name/gf/gf2x/package.nix
index 6a07a36cea97..183248b01094 100644
--- a/pkgs/by-name/gf/gf2x/package.nix
+++ b/pkgs/by-name/gf/gf2x/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "gf2x";
     repo = "gf2x";
     rev = "gf2x-${finalAttrs.version}";
-    sha256 = "04g5jg0i4vz46b4w2dvbmahwzi3k6b8g515mfw7im1inc78s14id";
+    hash = "sha256-LZKg0WE2hhoPd7WE8tAyc8TPoaprN8HJMuRvEsGT5RE=";
   };
 
   patches = [
diff --git a/pkgs/by-name/gn/gnome-desktop-testing/package.nix b/pkgs/by-name/gn/gnome-desktop-testing/package.nix
index 4e5af574cd7f..afc7af0f6590 100644
--- a/pkgs/by-name/gn/gnome-desktop-testing/package.nix
+++ b/pkgs/by-name/gn/gnome-desktop-testing/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GNOME";
     repo = "gnome-desktop-testing";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-PWn4eEZskY0YgMpf6O2dgXNSu8b8T311vFHREv2HE/Q=";
+    hash = "sha256-PWn4eEZskY0YgMpf6O2dgXNSu8b8T311vFHREv2HE/Q=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gn/gnome-firmware/package.nix b/pkgs/by-name/gn/gnome-firmware/package.nix
index 0f305e85e0b9..275935ea9d94 100644
--- a/pkgs/by-name/gn/gnome-firmware/package.nix
+++ b/pkgs/by-name/gn/gnome-firmware/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "World";
     repo = "gnome-firmware";
     rev = finalAttrs.version;
-    sha256 = "sha256-3uU0N40O1eoK5JHWMwacSrBzOTq/c+qYwoH9kBOsqrM=";
+    hash = "sha256-3uU0N40O1eoK5JHWMwacSrBzOTq/c+qYwoH9kBOsqrM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gt/gtk-mac-integration/package.nix b/pkgs/by-name/gt/gtk-mac-integration/package.nix
index 19976e462e15..6cbfc252c252 100644
--- a/pkgs/by-name/gt/gtk-mac-integration/package.nix
+++ b/pkgs/by-name/gt/gtk-mac-integration/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     owner = "GNOME";
     repo = "gtk-mac-integration";
     rev = "gtk-mac-integration-${version}";
-    sha256 = "0sc0m3p8r5xfh5i4d7dg72kfixx9yi4f800y43bszyr88y52jkga";
+    hash = "sha256-6k0pikco+6/XIB4A5Ej0qffopjivnUZiga6XjO6ogGk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gt/gtkglext/package.nix b/pkgs/by-name/gt/gtkglext/package.nix
index ef8f849efd77..bd06eac87ee3 100644
--- a/pkgs/by-name/gt/gtkglext/package.nix
+++ b/pkgs/by-name/gt/gtkglext/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     # build fixes
     # https://gitlab.gnome.org/Archive/gtkglext/merge_requests/1
     rev = "ad95fbab68398f81d7a5c895276903b0695887e2";
-    sha256 = "1d1bp4635nla7d07ci40c7w4drkagdqk8wg93hywvdipmjfb4yqb";
+    hash = "sha256-C3uynKw3ts09HOlxNHF7auZG+GGARHZAO4raMgy5K7Q=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/ha/hammer/package.nix b/pkgs/by-name/ha/hammer/package.nix
index 364d8bf48789..9bbc88d5bea5 100644
--- a/pkgs/by-name/ha/hammer/package.nix
+++ b/pkgs/by-name/ha/hammer/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "hammer";
     repo = "hammer";
     rev = finalAttrs.version;
-    sha256 = "sha256-xMZhUnycGeHkNZfHQ2d9mETti8HwGHZNskFqh9f0810=";
+    hash = "sha256-xMZhUnycGeHkNZfHQ2d9mETti8HwGHZNskFqh9f0810=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ha/hash-identifier/package.nix b/pkgs/by-name/ha/hash-identifier/package.nix
index 1e861cd7181d..6f41df74ce2d 100644
--- a/pkgs/by-name/ha/hash-identifier/package.nix
+++ b/pkgs/by-name/ha/hash-identifier/package.nix
@@ -12,7 +12,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "kalilinux";
     repo = "packages/hash-identifier";
     rev = "kali/${finalAttrs.version}+git20180314-0kali1";
-    sha256 = "1amz48ijwjjkccg6gmdn3ffnyp2p52ksagy4m9gy8l2v5wj3j32h";
+    hash = "sha256-UAw5JC9bUORfqsQ/pacoV1xvnRu21WceY1NKLiMiv6o=";
   };
 
   pyproject = false; # no setup.py
diff --git a/pkgs/by-name/ic/icmake/package.nix b/pkgs/by-name/ic/icmake/package.nix
index df6843d591de..41524d71eafa 100644
--- a/pkgs/by-name/ic/icmake/package.nix
+++ b/pkgs/by-name/ic/icmake/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "9.03.01";
 
   src = fetchFromGitLab {
-    sha256 = "05r0a69w0hv2qhjpb2bxd0lmp2vv5r2d4iggg6ly4miam0i318jy";
+    hash = "sha256-XqIwIqgqVuKpee9F0kQue4tbKWh9iXUlxGJDwJNRIBc=";
     rev = finalAttrs.version;
     repo = "icmake";
     owner = "fbb-git";
diff --git a/pkgs/by-name/ir/irker/package.nix b/pkgs/by-name/ir/irker/package.nix
index 1d6ef18531b6..1b3eb817e982 100644
--- a/pkgs/by-name/ir/irker/package.nix
+++ b/pkgs/by-name/ir/irker/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
     owner = "esr";
     repo = "irker";
     rev = "dc0f65a7846a3922338e72d8c6140053fe914b54";
-    sha256 = "1hslwqa0gqsnl3l6hd5hxpn0wlachxd51infifhlwhyhd6iwgx8p";
+    hash = "sha256-F/XHo2nQQ06hi87GUFqHTFEO7O2wNGjooFbjBxTmVMM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ju/jumpnbump/package.nix b/pkgs/by-name/ju/jumpnbump/package.nix
index 8414b9e23115..76334bc79917 100644
--- a/pkgs/by-name/ju/jumpnbump/package.nix
+++ b/pkgs/by-name/ju/jumpnbump/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
     owner = "LibreGames";
     repo = "jumpnbump";
     rev = "5744738211ca691444f779aafee3537fb3562516";
-    sha256 = "0f1k26jicmb95bx19wgcdpwsbbl343i7mqqqc2z9lkb8drlsyqcy";
+    hash = "sha256-nmGvaW5oTZq+YBjjeuIgg66l+W3s8RT6KmlVFqURMzg=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
diff --git a/pkgs/by-name/li/libdmapsharing/package.nix b/pkgs/by-name/li/libdmapsharing/package.nix
index 26c9d8cbc939..3d14d274086c 100644
--- a/pkgs/by-name/li/libdmapsharing/package.nix
+++ b/pkgs/by-name/li/libdmapsharing/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     owner = "GNOME";
     repo = "libdmapsharing";
     rev = "${lib.toUpper pname}_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "oR9lpOFxgGfrtzncFT6dbmhKQfcuH/NvhOR/USHAHQc=";
+    hash = "sha256-oR9lpOFxgGfrtzncFT6dbmhKQfcuH/NvhOR/USHAHQc=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/li/libfprint-2-tod1-vfs0090/package.nix b/pkgs/by-name/li/libfprint-2-tod1-vfs0090/package.nix
index e93b857febe2..791196c2bcce 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-vfs0090/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-vfs0090/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
     owner = "3v1n0";
     repo = "libfprint-tod-vfs0090";
     rev = "6084a1545589beec0c741200b18b0902cca225ba";
-    sha256 = "sha256-tSML/8USd/LuHF/YGLvNgykixF6VYtfE4SXzeV47840=";
+    hash = "sha256-tSML/8USd/LuHF/YGLvNgykixF6VYtfE4SXzeV47840=";
   };
 
   patches = [
diff --git a/pkgs/by-name/li/libglvnd/package.nix b/pkgs/by-name/li/libglvnd/package.nix
index ca44fa89cf7d..063a5a7fbfe5 100644
--- a/pkgs/by-name/li/libglvnd/package.nix
+++ b/pkgs/by-name/li/libglvnd/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "glvnd";
     repo = "libglvnd";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-2U9JtpGyP4lbxtVJeP5GUgh5XthloPvFIw28+nldYx8=";
+    hash = "sha256-2U9JtpGyP4lbxtVJeP5GUgh5XthloPvFIw28+nldYx8=";
   };
 
   patches = [
diff --git a/pkgs/by-name/li/libhandy_0/package.nix b/pkgs/by-name/li/libhandy_0/package.nix
index 563ca1e9cd18..519e74e986c3 100644
--- a/pkgs/by-name/li/libhandy_0/package.nix
+++ b/pkgs/by-name/li/libhandy_0/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Librem5";
     repo = "libhandy";
     rev = "v${finalAttrs.version}";
-    sha256 = "1y23k623sjkldfrdiwfarpchg5mg58smcy1pkgnwfwca15wm1ra5";
+    hash = "sha256-ReVQeQmKccftmzd4VjUqr5YH2c3K8diya3RKPYSZQ/g=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/li/libinsane/package.nix b/pkgs/by-name/li/libinsane/package.nix
index 68663010e738..115562cbe843 100644
--- a/pkgs/by-name/li/libinsane/package.nix
+++ b/pkgs/by-name/li/libinsane/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     group = "World";
     owner = "OpenPaperwork";
     rev = finalAttrs.version;
-    sha256 = "sha256-2BLg8zB0InPJqK9JypQIMVXIJndo9ZuNB4OeOAo/Hsc=";
+    hash = "sha256-2BLg8zB0InPJqK9JypQIMVXIJndo9ZuNB4OeOAo/Hsc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/li/libqrtr-glib/package.nix b/pkgs/by-name/li/libqrtr-glib/package.nix
index 0f8857b2d204..d8983e84ac37 100644
--- a/pkgs/by-name/li/libqrtr-glib/package.nix
+++ b/pkgs/by-name/li/libqrtr-glib/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "mobile-broadband";
     repo = "libqrtr-glib";
     rev = finalAttrs.version;
-    sha256 = "sha256-1zsGwZogsI0QvIvvQy5FhcRSq2Q75/J724OcM+K/QBo=";
+    hash = "sha256-1zsGwZogsI0QvIvvQy5FhcRSq2Q75/J724OcM+K/QBo=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/li/libvdwxc/package.nix b/pkgs/by-name/li/libvdwxc/package.nix
index 7d9eed9c1741..31ebc5a0eb37 100644
--- a/pkgs/by-name/li/libvdwxc/package.nix
+++ b/pkgs/by-name/li/libvdwxc/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
     owner = "libvdwxc";
     repo = "libvdwxc";
     rev = "92f4910c6ac88e111db2fb3a518089d0510c53b0";
-    sha256 = "1c7pjrvifncbdyngs2bv185imxbcbq64nka8gshhp8n2ns6fids6";
+    hash = "sha256-RrfojLbCoguhfkhNSwxebPUaCwp7Cf2sb4tZF3eW97A=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/lm/lmdb/package.nix b/pkgs/by-name/lm/lmdb/package.nix
index f228bf12fd4f..2766704027d8 100644
--- a/pkgs/by-name/lm/lmdb/package.nix
+++ b/pkgs/by-name/lm/lmdb/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "openldap";
     repo = "openldap";
     rev = "LMDB_${version}";
-    sha256 = "sha256-iOwjUqR2ChCEUDsIFEetVktCD7Mx3R5JgHE+qIhBd5I=";
+    hash = "sha256-iOwjUqR2ChCEUDsIFEetVktCD7Mx3R5JgHE+qIhBd5I=";
   };
 
   postUnpack = "sourceRoot=\${sourceRoot}/libraries/liblmdb";
diff --git a/pkgs/by-name/lu/lugaru/package.nix b/pkgs/by-name/lu/lugaru/package.nix
index e32937a32d13..d8521a9b203c 100644
--- a/pkgs/by-name/lu/lugaru/package.nix
+++ b/pkgs/by-name/lu/lugaru/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     owner = "osslugaru";
     repo = "lugaru";
     rev = version;
-    sha256 = "089rblf8xw3c6dq96vnfla6zl8gxcpcbc1bj5jysfpq63hhdpypz";
+    hash = "sha256-//rbIBwGX6e9LHIFtthl/SH6jaLObpNwM2zwjhxdOSE=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/me/meek/package.nix b/pkgs/by-name/me/meek/package.nix
index 655ddbaaf8cc..8c6f80215947 100644
--- a/pkgs/by-name/me/meek/package.nix
+++ b/pkgs/by-name/me/meek/package.nix
@@ -15,7 +15,7 @@ buildGoModule (finalAttrs: {
     owner = "anti-censorship/pluggable-transports";
     repo = "meek";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-zmIRXrHWrEzR+RcX/gkuqw2oBmyGoXDQ45ZjA4vwGSs=";
+    hash = "sha256-zmIRXrHWrEzR+RcX/gkuqw2oBmyGoXDQ45ZjA4vwGSs=";
   };
 
   vendorHash = "sha256-eAO6vEPKqWWZkmJXmOCeTa7TE8opynYvvxzPDSe9p+I=";
diff --git a/pkgs/by-name/mi/michabo/package.nix b/pkgs/by-name/mi/michabo/package.nix
index 4e9875d1d78f..e669290091d1 100644
--- a/pkgs/by-name/mi/michabo/package.nix
+++ b/pkgs/by-name/mi/michabo/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     owner = "kaniini";
     repo = "michabo";
     rev = "v${version}";
-    sha256 = "0pl4ymdb36r0kwlclfjjp6b1qml3fm9ql7ag5inprny5y8vcjpzn";
+    hash = "sha256-9l/JNvLF23xtLE8dilN1g1YclrlSOsoonyCbsVr1hF4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/mi/minicom/package.nix b/pkgs/by-name/mi/minicom/package.nix
index 1bffbdda9706..21ac27165cda 100644
--- a/pkgs/by-name/mi/minicom/package.nix
+++ b/pkgs/by-name/mi/minicom/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "minicom-team";
     repo = "minicom";
     rev = finalAttrs.version;
-    sha256 = "sha256-Gj7inEj630krn2IU/XTWql11vIRh3Pl5U73J3BcGYpY=";
+    hash = "sha256-Gj7inEj630krn2IU/XTWql11vIRh3Pl5U73J3BcGYpY=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/mm/mmixware/package.nix b/pkgs/by-name/mm/mmixware/package.nix
index c7dc99a1b342..475fb9c8e01b 100644
--- a/pkgs/by-name/mm/mmixware/package.nix
+++ b/pkgs/by-name/mm/mmixware/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
     owner = "mmix";
     repo = "mmixware";
     rev = "9205420225f4227462e37e298ee482a5c37e9c23";
-    sha256 = "sha256-u6eGc+R9xsr4sMslj1ytgSUY54qSOONEc3QtbY2r+8A=";
+    hash = "sha256-u6eGc+R9xsr4sMslj1ytgSUY54qSOONEc3QtbY2r+8A=";
   };
 
   hardeningDisable = [ "format" ];
diff --git a/pkgs/by-name/mo/monado-vulkan-layers/package.nix b/pkgs/by-name/mo/monado-vulkan-layers/package.nix
index d64763da58bf..02a44df56626 100644
--- a/pkgs/by-name/mo/monado-vulkan-layers/package.nix
+++ b/pkgs/by-name/mo/monado-vulkan-layers/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
     owner = "monado";
     repo = "utilities/vulkan-layers";
     rev = "ae43cdcbd25c56e3481bbc8a0ce2bfcebba9f7c2";
-    sha256 = "sha256-QabYVKcenW+LQ+QSjUoQOLOQAVHdjE0YXd+1WsdzNPc=";
+    hash = "sha256-QabYVKcenW+LQ+QSjUoQOLOQAVHdjE0YXd+1WsdzNPc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/mo/moserial/package.nix b/pkgs/by-name/mo/moserial/package.nix
index b42e2e48e520..779a4a5e3e5f 100644
--- a/pkgs/by-name/mo/moserial/package.nix
+++ b/pkgs/by-name/mo/moserial/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GNOME";
     repo = "moserial";
     rev = "moserial_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    sha256 = "sha256-wfdI51ECqVNcUrIVjYBijf/yqpiwSQeMiKaVJSSma3k=";
+    hash = "sha256-wfdI51ECqVNcUrIVjYBijf/yqpiwSQeMiKaVJSSma3k=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/mp/mpfi/package.nix b/pkgs/by-name/mp/mpfi/package.nix
index 4076f1840229..2f3fcc7f7dfa 100644
--- a/pkgs/by-name/mp/mpfi/package.nix
+++ b/pkgs/by-name/mp/mpfi/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     # rev = version;
     rev = if version == "1.5.4" then "feab26bc54529417af983950ddbffb3a4c334d4f" else version;
 
-    sha256 = "sha256-aj/QmJ38ifsW36JFQcbp55aIQRvOpiqLHwEh/aFXsgo=";
+    hash = "sha256-aj/QmJ38ifsW36JFQcbp55aIQRvOpiqLHwEh/aFXsgo=";
   };
 
   sourceRoot = "${src.name}/mpfi";
diff --git a/pkgs/by-name/ne/nemo-qml-plugin-dbus/package.nix b/pkgs/by-name/ne/nemo-qml-plugin-dbus/package.nix
index bfc7a9f8b48f..3c1dfb31d7c2 100644
--- a/pkgs/by-name/ne/nemo-qml-plugin-dbus/package.nix
+++ b/pkgs/by-name/ne/nemo-qml-plugin-dbus/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "mer-core";
     repo = "nemo-qml-plugin-dbus";
     rev = version;
-    sha256 = "1ilg929456d3k0xkvxa5r4k7i4kkw9i8kgah5xx1yq0d9wka0l77";
+    hash = "sha256-51CgJk8NYB96L1C9iWLic5J4JslF9T07mKOZQpJIj8Y=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ne/networkmanager-iodine/package.nix b/pkgs/by-name/ne/networkmanager-iodine/package.nix
index 40a86603edaf..579a52556253 100644
--- a/pkgs/by-name/ne/networkmanager-iodine/package.nix
+++ b/pkgs/by-name/ne/networkmanager-iodine/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
     owner = "GNOME";
     repo = "network-manager-iodine";
     rev = "ce18eb60893887e104a7623fb919264c12769d03";
-    sha256 = "wQVajbnw8q544APKQJfoUb7JaSH8MU3qQN3Gp6mYReE=";
+    hash = "sha256-wQVajbnw8q544APKQJfoUb7JaSH8MU3qQN3Gp6mYReE=";
   };
 
   patches = [
diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 17e749cc1761..df07ed716caa 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -55,7 +55,7 @@ in
       owner = "razer";
       repo = "Octoprint_ABL_Expert";
       rev = version;
-      sha256 = "0ij3rvdwya1sbymwm5swlh2j4jagb6fal945g88zrzh5xf26hzjh";
+      hash = "sha256-UH5ohOsF/vwReoUkqpxZT0kiBaRcl8qrXzooz9vOQ0Y=";
     };
 
     meta = {
diff --git a/pkgs/by-name/on/onioncircuits/package.nix b/pkgs/by-name/on/onioncircuits/package.nix
index 10b5fa1689f3..5004b8746943 100644
--- a/pkgs/by-name/on/onioncircuits/package.nix
+++ b/pkgs/by-name/on/onioncircuits/package.nix
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "tails";
     repo = "onioncircuits";
     rev = version;
-    sha256 = "sha256-hk4pwPTtj4wt58Wn3NbGc5yQt/FJGdcZC9BbNgvaMqY=";
+    hash = "sha256-hk4pwPTtj4wt58Wn3NbGc5yQt/FJGdcZC9BbNgvaMqY=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/os/os-prober/package.nix b/pkgs/by-name/os/os-prober/package.nix
index 5cbc555ad8fa..6879a60550c0 100644
--- a/pkgs/by-name/os/os-prober/package.nix
+++ b/pkgs/by-name/os/os-prober/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "installer-team";
     repo = "os-prober";
     rev = finalAttrs.version;
-    sha256 = "sha256-JK1+xzbl1EyHZ4E6pmQ5NDbtivZvFySHX+JkWodxyl4=";
+    hash = "sha256-JK1+xzbl1EyHZ4E6pmQ5NDbtivZvFySHX+JkWodxyl4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/os/osmctools/package.nix b/pkgs/by-name/os/osmctools/package.nix
index 9e84e11d31c7..22c8923b4e11 100644
--- a/pkgs/by-name/os/osmctools/package.nix
+++ b/pkgs/by-name/os/osmctools/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "osm-c-tools";
     repo = "osmctools";
     rev = finalAttrs.version;
-    sha256 = "1m8d3r1q1v05pkr8k9czrmb4xjszw6hvgsf3kn9pf0v14gpn4r8f";
+    hash = "sha256-DmVi7yNhA3eTncPpt6HhX8tOVs2fpYnyvAXsgEMeDdU=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/po/poly2tri-c/package.nix b/pkgs/by-name/po/poly2tri-c/package.nix
index af2e560dea09..fa3c178debb6 100644
--- a/pkgs/by-name/po/poly2tri-c/package.nix
+++ b/pkgs/by-name/po/poly2tri-c/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jtojnar";
     repo = "poly2tri-c";
     rev = "p2tc-${finalAttrs.version}";
-    sha256 = "158vm3wqfxs22b74kqc4prlvjny38qqm3kz5wrgasmx0qciwh0g8";
+    hash = "sha256-6AHII8OgV61e5uXPUTFGw1u5ab6E4UnOEkJ3h/moG5U=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/qp/qpwgraph/package.nix b/pkgs/by-name/qp/qpwgraph/package.nix
index 2c49e7b62adb..74edc4de1008 100644
--- a/pkgs/by-name/qp/qpwgraph/package.nix
+++ b/pkgs/by-name/qp/qpwgraph/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rncbc";
     repo = "qpwgraph";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-KZXKGujfn6IZff28eMmM+UwH1+T3/mEOiysecwWOO1o=";
+    hash = "sha256-KZXKGujfn6IZff28eMmM+UwH1+T3/mEOiysecwWOO1o=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/qt/qtemu/package.nix b/pkgs/by-name/qt/qtemu/package.nix
index 8d6abd65e517..ff893dc402e1 100644
--- a/pkgs/by-name/qt/qtemu/package.nix
+++ b/pkgs/by-name/qt/qtemu/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "qtemu";
     repo = "gui";
     rev = finalAttrs.version;
-    sha256 = "1555178mkfw0gwmw8bsxmg4339j2ifp0yb4b2f39nxh9hwshg07j";
+    hash = "sha256-8oAHNYcJdpuGE4ssD66LQqYxyKtdL8Qrf4C7WdEJpZQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ri/riseup-vpn/package.nix b/pkgs/by-name/ri/riseup-vpn/package.nix
index cfb2b5d98fc4..90ed5a75cda0 100644
--- a/pkgs/by-name/ri/riseup-vpn/package.nix
+++ b/pkgs/by-name/ri/riseup-vpn/package.nix
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
     repo = "bitmask-vpn";
     rev = "8b3ac473f64b6de0262fbf945ff25af8029134f1";
     leaveDotGit = true;
-    sha256 = "sha256-XUgCVHnTLZXFU+r0s1yuYryWNBJRgQrFlf3g1iRrLWs=";
+    hash = "sha256-XUgCVHnTLZXFU+r0s1yuYryWNBJRgQrFlf3g1iRrLWs=";
   };
   vendorHash = null;
 
diff --git a/pkgs/by-name/ro/rofi-pulse-select/package.nix b/pkgs/by-name/ro/rofi-pulse-select/package.nix
index 3230457b85b4..da9e67951c68 100644
--- a/pkgs/by-name/ro/rofi-pulse-select/package.nix
+++ b/pkgs/by-name/ro/rofi-pulse-select/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "DamienCassou";
     repo = "rofi-pulse-select";
     rev = finalAttrs.version;
-    sha256 = "1405v0bh2m8ip9c23l95i8iq2gfrpanc6f4dz17nysdcff2ay2p3";
+    hash = "sha256-4wqvhHOsaW9P+I04w6y62T2BI4ol0SFYuhFVARfYBZA=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/ro/rofi-vpn/package.nix b/pkgs/by-name/ro/rofi-vpn/package.nix
index ed853594fc63..5e4b46c07ccd 100644
--- a/pkgs/by-name/ro/rofi-vpn/package.nix
+++ b/pkgs/by-name/ro/rofi-vpn/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "DamienCassou";
     repo = "rofi-vpn";
     rev = "v${finalAttrs.version}";
-    sha256 = "04jcfb2jy8yyrk4mg68krwh3zb5qcyj1aq1bwk96fhybrq9k2hhp";
+    hash = "sha256-F0IxE87LQ2fS5CtgFaRnuKw/IM8TmVfJzN4jL8VyTBI=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/se/sensible-utils/package.nix b/pkgs/by-name/se/sensible-utils/package.nix
index 9315369fb4f9..dcb3b13af28e 100644
--- a/pkgs/by-name/se/sensible-utils/package.nix
+++ b/pkgs/by-name/se/sensible-utils/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "debian";
     repo = "sensible-utils";
     rev = "debian/${finalAttrs.version}";
-    sha256 = "sha256-vxzCICkF3KDBe+IIZ63JMiZmfHOllHf1Xtw/vWaimc8=";
+    hash = "sha256-vxzCICkF3KDBe+IIZ63JMiZmfHOllHf1Xtw/vWaimc8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/sh/shntool/package.nix b/pkgs/by-name/sh/shntool/package.nix
index fdd6919eb0ef..9fa975a20ad8 100644
--- a/pkgs/by-name/sh/shntool/package.nix
+++ b/pkgs/by-name/sh/shntool/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "debian";
     repo = "shntool";
     rev = "debian/${finalAttrs.version}";
-    sha256 = "sha256-Qn4LwVx34EhypiZDIxuveNhePigkuiICn1nBukoQf5Y=";
+    hash = "sha256-Qn4LwVx34EhypiZDIxuveNhePigkuiICn1nBukoQf5Y=";
   };
 
   patches = [
diff --git a/pkgs/by-name/si/signing-party/package.nix b/pkgs/by-name/si/signing-party/package.nix
index c402993a0326..185476a7fdf3 100644
--- a/pkgs/by-name/si/signing-party/package.nix
+++ b/pkgs/by-name/si/signing-party/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "signing-party-team";
     repo = "signing-party";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-hUlMClx/TRmnC2Ah6MIsNGpZGI/KmgWt2z4XzbIAnag=";
+    hash = "sha256-hUlMClx/TRmnC2Ah6MIsNGpZGI/KmgWt2z4XzbIAnag=";
   };
 
   # TODO: Get this patch upstream...
diff --git a/pkgs/by-name/si/simgrid/package.nix b/pkgs/by-name/si/simgrid/package.nix
index 7a62be7c2435..8477302d1d02 100644
--- a/pkgs/by-name/si/simgrid/package.nix
+++ b/pkgs/by-name/si/simgrid/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     owner = "simgrid";
     repo = "simgrid";
     rev = "v${version}";
-    sha256 = "sha256-d5yzlR2uo//EcFtqhNUU2q/RCwBiXrRNUAMkEbA49ZQ=";
+    hash = "sha256-d5yzlR2uo//EcFtqhNUU2q/RCwBiXrRNUAMkEbA49ZQ=";
   };
 
   patches = [
diff --git a/pkgs/by-name/sn/snowflake/package.nix b/pkgs/by-name/sn/snowflake/package.nix
index 819f410a2d9c..e4aa6040e4d9 100644
--- a/pkgs/by-name/sn/snowflake/package.nix
+++ b/pkgs/by-name/sn/snowflake/package.nix
@@ -14,7 +14,7 @@ buildGoModule (finalAttrs: {
     owner = "anti-censorship/pluggable-transports";
     repo = "snowflake";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-MvV1kP+Xm3a4Q8+YZLwC9vpVK54ltb73cRkJhReSA2U=";
+    hash = "sha256-MvV1kP+Xm3a4Q8+YZLwC9vpVK54ltb73cRkJhReSA2U=";
   };
 
   vendorHash = "sha256-onxJDRURyQIA+t4PbuIk14VkVUFnuALTteF9nfMZuBY=";
diff --git a/pkgs/by-name/sp/spectre-cli/package.nix b/pkgs/by-name/sp/spectre-cli/package.nix
index 3a3c9c4f0082..c3eb111d12bf 100644
--- a/pkgs/by-name/sp/spectre-cli/package.nix
+++ b/pkgs/by-name/sp/spectre-cli/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "spectre.app";
     repo = "cli";
     rev = "a5e7aab28f44b90e5bd1204126339a81f64942d2";
-    sha256 = "1hp4l1rhg7bzgx0hcai08rvcy6l9645sfngy2cr96l1bpypcld5i";
+    hash = "sha256-sTTKrr8rUJMyE/5ZpwsxiRrPdkYgKgZBf3+dB3Og5MI=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/by-name/ur/urn/package.nix b/pkgs/by-name/ur/urn/package.nix
index e8240a44650c..5d3330f22913 100644
--- a/pkgs/by-name/ur/urn/package.nix
+++ b/pkgs/by-name/ur/urn/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
     owner = "urn";
     repo = "urn";
     rev = "v${version}";
-    sha256 = "0nclr3d8ap0y5cg36i7g4ggdqci6m5q27y9f26b57km8p266kcpy";
+    hash = "sha256-/rJpjLiozlOWES75I3CpJjLc3iPvRDMeKx5chdrIlFk=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/us/usbredir/package.nix b/pkgs/by-name/us/usbredir/package.nix
index 2208c464d6ea..714fd438fd65 100644
--- a/pkgs/by-name/us/usbredir/package.nix
+++ b/pkgs/by-name/us/usbredir/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "spice";
     repo = "usbredir";
     rev = "${pname}-${version}";
-    sha256 = "sha256-a+RaJO70jxsrVwSG+PzDg2luvBHqBdNdRdLOGhdhjzY=";
+    hash = "sha256-a+RaJO70jxsrVwSG+PzDg2luvBHqBdNdRdLOGhdhjzY=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/wa/waffle/package.nix b/pkgs/by-name/wa/waffle/package.nix
index b44ff34a64fb..e52ce176c620 100644
--- a/pkgs/by-name/wa/waffle/package.nix
+++ b/pkgs/by-name/wa/waffle/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Mesa";
     repo = "waffle";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-VvkSZOddxTPukyPpngi4vxni/OqmMGJV7voiiM0uHXo=";
+    hash = "sha256-VvkSZOddxTPukyPpngi4vxni/OqmMGJV7voiiM0uHXo=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/wp/wp4nix/package.nix b/pkgs/by-name/wp/wp4nix/package.nix
index fba1d8a4e813..7000c4ab1588 100644
--- a/pkgs/by-name/wp/wp4nix/package.nix
+++ b/pkgs/by-name/wp/wp4nix/package.nix
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "helsinki-systems";
     repo = "wp4nix";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-WJteeFUMr684yZEtUP13MqRjJ1UAeo48AzOPdLEE65w=";
+    hash = "sha256-WJteeFUMr684yZEtUP13MqRjJ1UAeo48AzOPdLEE65w=";
   };
 
   vendorHash = null;
diff --git a/pkgs/by-name/x1/x11spice/package.nix b/pkgs/by-name/x1/x11spice/package.nix
index dcc34f162c23..9dd2f88db283 100644
--- a/pkgs/by-name/x1/x11spice/package.nix
+++ b/pkgs/by-name/x1/x11spice/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
     owner = "spice";
     repo = "x11spice";
     rev = "51d2a8ba3813469264959bb3ba2fc6fe08097be6";
-    sha256 = "0va5ix14vnqch59gq8wvrhw6q0w0n27sy70xx5kvfj2cl0h1xpg8";
+    hash = "sha256-6N0eIKBMSLdn6R0cr4+wgANsOMybI/xSgQzbTUKPRW0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xe/xedit/package.nix b/pkgs/by-name/xe/xedit/package.nix
index 8cf32e7bfe22..d34f6c7e98c7 100644
--- a/pkgs/by-name/xe/xedit/package.nix
+++ b/pkgs/by-name/xe/xedit/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     owner = "xorg/app";
     repo = "xedit";
     rev = "${pname}-${version}";
-    sha256 = "sha256-+nWtoqm+5ie2U5nFJRioftMkxJFNtws09kTelmWhqgA=";
+    hash = "sha256-+nWtoqm+5ie2U5nFJRioftMkxJFNtws09kTelmWhqgA=";
   };
 
   # ./lisp/mathimp.c:493:10: error: implicitly declaring library function 'finite' with type 'int (double)'
diff --git a/pkgs/by-name/xi/xidlehook/package.nix b/pkgs/by-name/xi/xidlehook/package.nix
index e2e84aa71d23..67e58a35150f 100644
--- a/pkgs/by-name/xi/xidlehook/package.nix
+++ b/pkgs/by-name/xi/xidlehook/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "xidlehook";
     rev = finalAttrs.version;
 
-    sha256 = "1pl7f8fhxfcy0c6c08vkagp0x1ak96vc5wgamigrk1nkd6l371lb";
+    hash = "sha256-i4YzqGnThplfrOrxwrZJU4UO7lNzI8AMA565Dh1yh94=";
   };
 
   cargoHash = "sha256-U1kjOWrFEp1pZnbawW2MCtC4UN7ELD/kcYWfEmn94Pg=";
diff --git a/pkgs/by-name/xm/xmagnify/package.nix b/pkgs/by-name/xm/xmagnify/package.nix
index eb9abf8515dc..815ae5e93c8f 100644
--- a/pkgs/by-name/xm/xmagnify/package.nix
+++ b/pkgs/by-name/xm/xmagnify/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "amiloradovsky";
     repo = "magnify";
     rev = finalAttrs.version;
-    sha256 = "1ngnp5f5zl3v35vhbdyjpymy6mwrs0476fm5nd7dzkba7n841jdh";
+    hash = "sha256-sMlAkD1qzd9Os6U6cwjQmVfjq7/StwV3GXvQX1y59tk=";
   };
 
   prePatch = ''
diff --git a/pkgs/by-name/xr/xrgears/package.nix b/pkgs/by-name/xr/xrgears/package.nix
index bfad870afae5..233ea7b0e920 100644
--- a/pkgs/by-name/xr/xrgears/package.nix
+++ b/pkgs/by-name/xr/xrgears/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
     owner = "monado";
     repo = "demos/xrgears";
     rev = "51ef6c779c8d3134d8df9eca1294779e61c8243f";
-    sha256 = "sha256-/j23NgqazHNKIJuRa05bycnvizifTUhth5XXI7HUNCw=";
+    hash = "sha256-/j23NgqazHNKIJuRa05bycnvizifTUhth5XXI7HUNCw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xt/xteddy/package.nix b/pkgs/by-name/xt/xteddy/package.nix
index 8b63869dea91..5d67d4df619f 100644
--- a/pkgs/by-name/xt/xteddy/package.nix
+++ b/pkgs/by-name/xt/xteddy/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "games-team";
     repo = "xteddy";
     rev = "debian/${finalAttrs.version}";
-    sha256 = "0rm7w78d6qajq4fvi4agyqm0c70f3c1i0cy2jdb6kqql2k8w78qy";
+    hash = "sha256-HqPD0RQU42lWk8IzEAMbDhwGKvZPkbgdwVJh09Dhp2Y=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xt/xtrace/package.nix b/pkgs/by-name/xt/xtrace/package.nix
index 9ed1225b2a7d..32c6269d7699 100644
--- a/pkgs/by-name/xt/xtrace/package.nix
+++ b/pkgs/by-name/xt/xtrace/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "debian";
     repo = "xtrace";
     rev = "xtrace-${finalAttrs.version}";
-    sha256 = "1yff6x847nksciail9jly41mv70sl8sadh0m5d847ypbjmxcwjpq";
+    hash = "sha256-+ErOepXr+kNQKxXApjSiGpxdA/FUJhpVZHraQ1A3zvk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ze/zeitgeist/package.nix b/pkgs/by-name/ze/zeitgeist/package.nix
index 79bb0c097aca..5f4a0bd86009 100644
--- a/pkgs/by-name/ze/zeitgeist/package.nix
+++ b/pkgs/by-name/ze/zeitgeist/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "zeitgeist";
     repo = "zeitgeist";
     rev = "v${finalAttrs.version}";
-    sha256 = "kG1N8DXgjYAJ8fbrGHsp7eTqB20H5smzRnW0PSRUYR0=";
+    hash = "sha256-kG1N8DXgjYAJ8fbrGHsp7eTqB20H5smzRnW0PSRUYR0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/idris-modules/graphviz.nix b/pkgs/development/idris-modules/graphviz.nix
index 2df9e62e3e84..7ff083e8d173 100644
--- a/pkgs/development/idris-modules/graphviz.nix
+++ b/pkgs/development/idris-modules/graphviz.nix
@@ -14,7 +14,7 @@ build-idris-package {
     owner = "mgttlinger";
     repo = "idris-graphviz";
     rev = "805da92ac888530134c3b4090fae0d025d86bb05";
-    sha256 = "12kzgjlwq6adflfc5zxpgjnaiszhiab6dcp878ysbz3zr2sihljx";
+    hash = "sha256-XVIYtch//KU9OuiyZpaK8OuorHy3/8IcdU0ZzKl8f4o=";
   };
 
   postUnpack = ''
diff --git a/pkgs/development/libraries/kquickimageedit/default.nix b/pkgs/development/libraries/kquickimageedit/default.nix
index 561d4cd3d357..1483b6887561 100644
--- a/pkgs/development/libraries/kquickimageedit/default.nix
+++ b/pkgs/development/libraries/kquickimageedit/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "libraries";
     repo = "kquickimageeditor";
     rev = "v${version}";
-    sha256 = "sha256-MluY8nkMtg1uLAStDZFDxyJoeDrcp3smZ4U5IG5sXMk=";
+    hash = "sha256-MluY8nkMtg1uLAStDZFDxyJoeDrcp3smZ4U5IG5sXMk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/libraries/wlroots/protocols.nix b/pkgs/development/libraries/wlroots/protocols.nix
index a99566333c3a..3247128c16ac 100644
--- a/pkgs/development/libraries/wlroots/protocols.nix
+++ b/pkgs/development/libraries/wlroots/protocols.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
     owner = "wlroots";
     repo = "wlr-protocols";
     rev = "4264185db3b7e961e7f157e1cc4fd0ab75137568";
-    sha256 = "Ztc07RLg+BZPondP/r6Jo3Fw1QY/z1QsFvdEuOqQshA=";
+    hash = "sha256-Ztc07RLg+BZPondP/r6Jo3Fw1QY/z1QsFvdEuOqQshA=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/ocaml-modules/bls12-381/gen.nix b/pkgs/development/ocaml-modules/bls12-381/gen.nix
index d5d5dd8d9c8c..ded841a5e96b 100644
--- a/pkgs/development/ocaml-modules/bls12-381/gen.nix
+++ b/pkgs/development/ocaml-modules/bls12-381/gen.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
     owner = "dannywillems";
     repo = "ocaml-bls12-381";
     rev = "${finalAttrs.version}-legacy";
-    sha256 = "qocIfQdv9rniOUykRulu2zWsqkzT0OrsGczgVKALRuk=";
+    hash = "sha256-qocIfQdv9rniOUykRulu2zWsqkzT0OrsGczgVKALRuk=";
   };
 
   duneVersion = "3";
diff --git a/pkgs/development/ocaml-modules/bz2/default.nix b/pkgs/development/ocaml-modules/bz2/default.nix
index 36d0efa13bb0..81f87d4a47f2 100644
--- a/pkgs/development/ocaml-modules/bz2/default.nix
+++ b/pkgs/development/ocaml-modules/bz2/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "irill";
     repo = "camlbz2";
     rev = version;
-    sha256 = "sha256-jBFEkLN2fbC3LxTu7C0iuhvNg64duuckBHWZoBxrV/U=";
+    hash = "sha256-jBFEkLN2fbC3LxTu7C0iuhvNg64duuckBHWZoBxrV/U=";
   };
 
   autoreconfFlags = [
diff --git a/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix b/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
index 4bbd89884f30..07445462efab 100644
--- a/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "libvirt";
     repo = "libvirt-ocaml";
     rev = "v${version}";
-    sha256 = "0xpkdmknk74yqxgw8z2w8b7ss8hpx92xnab5fsqg2byyj55gzf2k";
+    hash = "sha256-U7j/SpHeL/GwdmUp20XqFyKtz0JcfMRfx56caWdt83Y=";
   };
 
   propagatedBuildInputs = [ libvirt ];
diff --git a/pkgs/development/perl-modules/strip-nondeterminism/default.nix b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
index 039721faa111..684c1e53ae38 100644
--- a/pkgs/development/perl-modules/strip-nondeterminism/default.nix
+++ b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
@@ -24,7 +24,7 @@ buildPerlPackage rec {
     repo = "strip-nondeterminism";
     domain = "salsa.debian.org";
     rev = version;
-    sha256 = "C/812td9BX1YRqFpD9QYgBfzE+biZeAKgxoNcxpb6UU=";
+    hash = "sha256-C/812td9BX1YRqFpD9QYgBfzE+biZeAKgxoNcxpb6UU=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/python-modules/debts/default.nix b/pkgs/development/python-modules/debts/default.nix
index 25d37cc566f1..1cb2ad18211d 100644
--- a/pkgs/development/python-modules/debts/default.nix
+++ b/pkgs/development/python-modules/debts/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "almet";
     repo = "debts";
     rev = "d887bd8b340172d1c9bbcca6426529b8d1c2a241"; # no tags
-    sha256 = "1d66nka81mv9c07mki78lp5hdajqv4cq6aq2k7bh3mhkc5hwnwlg";
+    hash = "sha256-j3LLYWET1gHXmQIrgxnZWKoGy6XoxFkPYGnXgNS0xrQ=";
   };
 
   propagatedBuildInputs = [ jinja2 ];
diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 2bccc9e19a15..dc5557fd7f1c 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -53,7 +53,7 @@ let
     owner = "installer-team";
     repo = "busybox";
     rev = "debian/1%${debianVersion}";
-    sha256 = "sha256-6r0RXtmqGXtJbvLSD1Ma1xpqR8oXL2bBKaUE/cSENL8=";
+    hash = "sha256-6r0RXtmqGXtJbvLSD1Ma1xpqR8oXL2bBKaUE/cSENL8=";
   };
   debianDispatcherScript = "${debianSource}/debian/tree/udhcpc/etc/udhcpc/default.script";
   outDispatchPath = "$out/default.script";
diff --git a/pkgs/tools/package-management/akku/akku.nix b/pkgs/tools/package-management/akku/akku.nix
index 28b410ceb4b9..6ea880166bb7 100644
--- a/pkgs/tools/package-management/akku/akku.nix
+++ b/pkgs/tools/package-management/akku/akku.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     owner = "akkuscm";
     repo = "akku";
     rev = "c37e3e9e320cf9ab363eaf557771c95a4dbb55b6";
-    sha256 = "sha256-AhdbhAO1etkyyFyHevnq5dBX8q/3mHy7lF0Keo84x2U=";
+    hash = "sha256-AhdbhAO1etkyyFyHevnq5dBX8q/3mHy7lF0Keo84x2U=";
   };
 
   nativeBuildInputs = [
