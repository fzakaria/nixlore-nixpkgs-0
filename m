From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] Changes: pre-release housekeeping
Date: Sun, 03 Aug 2025 13:22:15 +0000
Message-ID: <430636.patch.d83e79aa2e2c@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/d83e79aa2e2c4661f85b9bc049a32bdb6a8fa49f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES   | 9 +++++++--
 .../ca/calamares-nixos-extensions/src/CMakeLists.txt     | 2 +-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES b/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES
index da396b68d6a9..f40e47efc56b 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES
@@ -7,14 +7,19 @@ changes and contributors are listed. Note that Calamares-Extensions does not
 have a historical changelog -- this log starts with version 1.0.0.
 
 
-# 1.x.x (unreleased) #
+# 1.1.1 (2021-02-23) #
 
 This release contains contributions from (alphabetically by first name):
+ - Oliver Smith
  - Undef
 
 Changes and new modules in this release:
+ - Branding has a new example, *image-slideshow*, for a QML-based
+   slideshow with only images.
+ - CI now builds the extensions against a recent Calamares build.
  - *mobile* add ability to select target filesystem.
- - *mobile* rename cmdMkfsRoot to cmdMkfsRootExt4
+ - *mobile* rename `cmdMkfsRoot` to `cmdMkfsRootExt4`.
+ - *mobile* wait screen has been re-worded.
 
 
 # 1.1.0 (2021-01-04) #
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
index f38a11734992..a06a1e256029 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
@@ -26,7 +26,7 @@
 #
 cmake_minimum_required(VERSION 3.3 FATAL_ERROR)
 project(calamares-extensions
-    VERSION 1.1.0
+    VERSION 1.1.1
     LANGUAGES CXX
 )
 
