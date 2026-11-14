From: "Peter Hansson" <peter.hansson17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kftray: add aws-lc, libgit2 and sqlite to fix build
Date: Sat, 14 Nov 2026 11:50:12 +0000
Message-ID: <588100.patch.e3da8fddcbaf@nixpkgs.nixlore.dev>
In-Reply-To: <588100@nixpkgs.nixlore.dev>
References: <588100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588100/commits/e3da8fddcbaf8f1da0b55a38b2f365e458510546
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kf/kftray/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/kf/kftray/package.nix b/pkgs/by-name/kf/kftray/package.nix
index eb0f7c79deaf..1480fa9ca020 100644
--- a/pkgs/by-name/kf/kftray/package.nix
+++ b/pkgs/by-name/kf/kftray/package.nix
@@ -9,6 +9,9 @@
   lib,
   libayatana-appindicator,
   libsoup_3,
+  aws-lc,
+  libgit2,
+  sqlite,
   nodejs,
   openssl,
   perl,
@@ -43,6 +46,9 @@ stdenv.mkDerivation (
         gtk3
         libayatana-appindicator
         webkitgtk_4_1
+        aws-lc
+        libgit2
+        sqlite
       ];
 
       nativeBuildInputs = [
@@ -89,6 +95,9 @@ stdenv.mkDerivation (
       libsoup_3
       webkitgtk_4_1
       libayatana-appindicator
+      aws-lc
+      libgit2
+      sqlite
     ];
 
     nativeBuildInputs = [
