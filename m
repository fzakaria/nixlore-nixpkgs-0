From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechatScripts.*: convert all sha256 to hash in all fetchers
Date: Fri, 16 Oct 2026 03:05:27 +0000
Message-ID: <574684.patch.24fd135ddb8d@nixpkgs.nixlore.dev>
In-Reply-To: <574684@nixpkgs.nixlore.dev>
References: <574684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574684/commits/24fd135ddb8dc5eb0acf6c9254e18139702c7159
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/weechat/scripts/buffer_autoset/default.nix | 2 +-
 .../networking/irc/weechat/scripts/colorize_nicks/default.nix | 2 +-
 .../networking/irc/weechat/scripts/edit/default.nix           | 2 +-
 .../networking/irc/weechat/scripts/highmon/default.nix        | 2 +-
 .../networking/irc/weechat/scripts/multiline/default.nix      | 2 +-
 .../networking/irc/weechat/scripts/url_hint/default.nix       | 2 +-
 .../irc/weechat/scripts/weechat-autosort/default.nix          | 2 +-
 .../networking/irc/weechat/scripts/weechat-go/default.nix     | 2 +-
 .../networking/irc/weechat/scripts/weechat-grep/default.nix   | 2 +-
 .../irc/weechat/scripts/weechat-notify-send/default.nix       | 2 +-
 .../networking/irc/weechat/scripts/weechat-otr/default.nix    | 4 ++--
 .../networking/irc/weechat/scripts/zncplayback/default.nix    | 2 +-
 12 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/scripts/buffer_autoset/default.nix b/pkgs/applications/networking/irc/weechat/scripts/buffer_autoset/default.nix
index c6a31cdc555d..e7c4a0adce79 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/buffer_autoset/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/buffer_autoset/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://raw.githubusercontent.com/weechat/scripts/2b308b44df39ba6563d02b2bcd40c384ec2777dc/python/buffer_autoset.py";
-    sha256 = "0csl3sfpijdbq1j6wabx347lvn91a24a2jfx5b5pspfxz7gixli1";
+    hash = "sha256-IdIe3/ndXX3LKt1JoYhQIdlNDxl9KW5kwKvJeJ0eVDM=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix b/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
index af6c76a3c292..e3553316649d 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/weechat/scripts/raw/bc8a9051800779a036ba11689a277cd5f03657b2/python/colorize_nicks.py";
-    sha256 = "0hiay88vvy171jiq6ahflm0ipb7sslfxwhmmm8psv6qk19rv2sxs";
+    hash = "sha256-umuxcwoTm60vqrVC3h3V+qwbQaUOKoOjDCf4vRHyKkI=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix b/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix
index fb2dfe072ef6..dbdd7c8152c7 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/edit/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "keith";
     repo = "edit-weechat";
     rev = version;
-    sha256 = "1s42r0l0xkhlp6rbc23cm4vlda91il6cg53w33hqfhd2wz91s66w";
+    hash = "sha256-3Bgd0ueiQYfhGHyUxwyNIalGN6lsCLayuRTODijIgug=";
   };
 
   dontBuild = true;
diff --git a/pkgs/applications/networking/irc/weechat/scripts/highmon/default.nix b/pkgs/applications/networking/irc/weechat/scripts/highmon/default.nix
index 33288a6cc426..4d5b75234b5a 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/highmon/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/highmon/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://raw.githubusercontent.com/KenjiE20/highmon/182e67d070c75efc81999e68c2ac7fdfe44d2872/highmon.pl";
-    sha256 = "1vvgzscb12l3cp2nq954fx6j3awvpjsb0nqylal51ps9cq9a3wir";
+    hash = "sha256-OfKhEmZJ31Cooh5bsLS8m6shTXekJGzFZYOKsJj+b+8=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix b/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
index 86814435fbfa..6e50b3a3bace 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://raw.githubusercontent.com/weechat/scripts/5f073d966e98d54344a91be4f5afc0ec9e2697dc/perl/multiline.pl";
-    sha256 = "sha256-TXbU2Q7Tm8iTwOQqrWpqHXuKrjoBFLyUWRsH+TsR9Lo=";
+    hash = "sha256-TXbU2Q7Tm8iTwOQqrWpqHXuKrjoBFLyUWRsH+TsR9Lo=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/applications/networking/irc/weechat/scripts/url_hint/default.nix b/pkgs/applications/networking/irc/weechat/scripts/url_hint/default.nix
index 21da32c9f00c..832b3378cc6a 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/url_hint/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/url_hint/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://raw.githubusercontent.com/weechat/scripts/10671d785ea3f9619d0afd0d7a1158bfa4ee3938/python/url_hint.py";
-    sha256 = "0aw59kq74yqh0qbdkldfl6l83d0bz833232xr2w4741szck43kss";
+    hash = "sha256-Ws9BJvs6kEO4yF0MMQb6C7SBqKGu0dkWBhB7cvBMhSs=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix
index 75873cb4c810..509d8149f252 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
     owner = "de-vri-es";
     repo = "weechat-autosort";
     rev = "d62fa8633015ebc2676060fcdae88c402977be46";
-    sha256 = "sha256-doYDRIWiuHam2i3r3J3BZuWEhopoN4jms/xPXGyypok=";
+    hash = "sha256-doYDRIWiuHam2i3r3J3BZuWEhopoN4jms/xPXGyypok=";
   };
 
   passthru.scripts = [ "autosort.py" ];
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix
index e4a52e1d82fa..681264e4c829 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/weechat/scripts/raw/414cff3ee605ba204b607742430a21443c035b08/python/go.py";
-    sha256 = "0bnbfpj1qg4yzwbikh1aw5ajc8l44lkb0y0m6mz8grpf5bxk5cwm";
+    hash = "sha256-lbMy+yru5od+NRV4sCYlhCImVeEqwBkX/548HOR1yy4=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix
index 578fa6bc26d6..b3df9ec2baff 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/weechat-grep/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/weechat/scripts/raw/5ee93d56f371c829d2798a5446a14292c180f70b/python/grep.py";
-    sha256 = "sha256-EVcoxjTTjXOYD8DppD+IULxpKerEdolmlgphrulFGC0=";
+    hash = "sha256-EVcoxjTTjXOYD8DppD+IULxpKerEdolmlgphrulFGC0=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix
index 4890a8bbe4b7..6c6c69ab3ac1 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/weechat-notify-send/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "s3rvac";
     repo = "weechat-notify-send";
     rev = "v${version}";
-    sha256 = "sha256-7uw0IdRSxhPrLqdgECKB9eOrtFj+2HTILBhakKiRuNQ=";
+    hash = "sha256-7uw0IdRSxhPrLqdgECKB9eOrtFj+2HTILBhakKiRuNQ=";
   };
 
   passthru.scripts = [ "notify_send.py" ];
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix
index cfba7ec0d2d8..ba55ce5f32fb 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix
@@ -23,7 +23,7 @@ let
     src = fetchgit {
       url = "https://salsa.debian.org/sramacher/python-crypto.git";
       rev = "debian/${version}";
-      sha256 = "1mahqmlgilgk0rn5hfkhza7kscfm7agdakkb6rqnif9g0qp3s52f";
+      hash = "sha256-ThQ9LgYvuWhxNmtO1Z461TE9j/pwOlhsBvPR+GjFUNU=";
     };
 
     postPatch = ''
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     repo = "weechat-otr";
     owner = "mmb";
     rev = "v${version}";
-    sha256 = "1lngv98y6883vk8z2628cl4d5y8jxy39w8245gjdvshl8g18k5s2";
+    hash = "sha256-QpeJwkMU6t3kK0QgnobvEvnSCGVIGPHR3AMh41Haz9I=";
   };
 
   patches = [
diff --git a/pkgs/applications/networking/irc/weechat/scripts/zncplayback/default.nix b/pkgs/applications/networking/irc/weechat/scripts/zncplayback/default.nix
index 890c82dd4b56..828030fa69e5 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/zncplayback/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/zncplayback/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/weechat/scripts/raw/bcc9643136addd2cd68ac957dd64e336e4f88aa1/python/zncplayback.py";
-    sha256 = "1k32p6naxg40g664ip48zvm61xza7l9az3v3rawmjw97i0mwz7y3";
+    hash = "sha256-w5/PK4gncVm5ymOPrxI96vdg6v6I3EiMeYC8rqy5Ysw=";
   };
 
   dontUnpack = true;
