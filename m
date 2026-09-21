From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: inline meta.homepage in src url
Date: Mon, 21 Sep 2026 02:25:24 +0000
Message-ID: <565396.patch.4ef493125b4d@nixpkgs.nixlore.dev>
In-Reply-To: <565396@nixpkgs.nixlore.dev>
References: <565396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565396/commits/4ef493125b4d9c030fd340bca690bfc3f14cda6f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus-glib/package.nix      | 2 +-
 pkgs/by-name/li/liboil/package.nix         | 2 +-
 pkgs/by-name/od/odt2txt/package.nix        | 2 +-
 pkgs/by-name/pe/peg/package.nix            | 2 +-
 pkgs/by-name/te/telepathy-glib/package.nix | 2 +-
 pkgs/by-name/te/tetgen_1_4/package.nix     | 2 +-
 pkgs/by-name/ti/tiptop/package.nix         | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/db/dbus-glib/package.nix b/pkgs/by-name/db/dbus-glib/package.nix
index e9a4c1370df1..448d235091dc 100644
--- a/pkgs/by-name/db/dbus-glib/package.nix
+++ b/pkgs/by-name/db/dbus-glib/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.114";
 
   src = fetchurl {
-    url = "${finalAttrs.meta.homepage}/releases/dbus-glib/dbus-glib-${finalAttrs.version}.tar.gz";
+    url = "https://dbus.freedesktop.org/releases/dbus-glib/dbus-glib-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-wJxcCFsqDjkbjufXg6HWP+RE6WcXzBgU1htej8KCenw=";
   };
 
diff --git a/pkgs/by-name/li/liboil/package.nix b/pkgs/by-name/li/liboil/package.nix
index 1d9789a75a9c..62a9d328de65 100644
--- a/pkgs/by-name/li/liboil/package.nix
+++ b/pkgs/by-name/li/liboil/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.3.17";
 
   src = fetchurl {
-    url = "${finalAttrs.meta.homepage}/download/liboil-${finalAttrs.version}.tar.gz";
+    url = "https://liboil.freedesktop.org/download/liboil-${finalAttrs.version}.tar.gz";
     sha256 = "0sgwic99hxlb1av8cm0albzh8myb7r3lpcwxfm606l0bkc3h4pqh";
   };
 
diff --git a/pkgs/by-name/od/odt2txt/package.nix b/pkgs/by-name/od/odt2txt/package.nix
index b1b2ed7ab845..2c247428bb87 100644
--- a/pkgs/by-name/od/odt2txt/package.nix
+++ b/pkgs/by-name/od/odt2txt/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.5";
 
   src = fetchurl {
-    url = "${finalAttrs.meta.homepage}/archive/v${finalAttrs.version}.tar.gz";
+    url = "https://github.com/dstosberg/odt2txt/archive/v${finalAttrs.version}.tar.gz";
     sha256 = "23a889109ca9087a719c638758f14cc3b867a5dcf30a6c90bf6a0985073556dd";
   };
 
diff --git a/pkgs/by-name/pe/peg/package.nix b/pkgs/by-name/pe/peg/package.nix
index 22c102d66062..09f61284fb64 100644
--- a/pkgs/by-name/pe/peg/package.nix
+++ b/pkgs/by-name/pe/peg/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1.20";
 
   src = fetchurl {
-    url = "${finalAttrs.meta.homepage}/peg-${finalAttrs.version}.tar.gz";
+    url = "http://piumarta.com/software/peg/peg-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-uLcXvJOll2ijXWUlZ5pODOlOa/ZvkrrPKXnGR0VytFo=";
   };
 
diff --git a/pkgs/by-name/te/telepathy-glib/package.nix b/pkgs/by-name/te/telepathy-glib/package.nix
index ad602c4e47da..bf555bcd315c 100644
--- a/pkgs/by-name/te/telepathy-glib/package.nix
+++ b/pkgs/by-name/te/telepathy-glib/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchurl {
-    url = "${finalAttrs.meta.homepage}/releases/telepathy-glib/telepathy-glib-${finalAttrs.version}.tar.gz";
+    url = "https://telepathy.freedesktop.org/releases/telepathy-glib/telepathy-glib-${finalAttrs.version}.tar.gz";
     sha256 = "sKN013HN0IESXzjDq9B5ZXZCMBxxpUPVVeK/IZGSc/A=";
   };
 
diff --git a/pkgs/by-name/te/tetgen_1_4/package.nix b/pkgs/by-name/te/tetgen_1_4/package.nix
index 879984c52330..9ab44b232186 100644
--- a/pkgs/by-name/te/tetgen_1_4/package.nix
+++ b/pkgs/by-name/te/tetgen_1_4/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.4.3";
 
   src = fetchurl {
-    url = "${finalAttrs.meta.homepage}/files/tetgen${finalAttrs.version}.tar.gz";
+    url = "http://tetgen.org/files/tetgen${finalAttrs.version}.tar.gz";
     sha256 = "0d70vjqdapmy1ghlsxjlvl5z9yp310zw697bapc4zxmp0sxi29wm";
   };
 
diff --git a/pkgs/by-name/ti/tiptop/package.nix b/pkgs/by-name/ti/tiptop/package.nix
index fd2e53458da0..4c847c76d09a 100644
--- a/pkgs/by-name/ti/tiptop/package.nix
+++ b/pkgs/by-name/ti/tiptop/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.3.1";
 
   src = fetchurl {
-    url = "${finalAttrs.meta.homepage}/releases/tiptop-${finalAttrs.version}.tar.gz";
+    url = "http://tiptop.gforge.inria.fr/releases/tiptop-${finalAttrs.version}.tar.gz";
     sha256 = "10j1138y3cj3hsmfz4w0bmk90523b0prqwi9nhb4z8xvjnf49i2i";
   };
 
