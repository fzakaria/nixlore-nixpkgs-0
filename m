From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] Changes: pre-release housekeeping
Date: Sun, 03 Aug 2025 13:22:01 +0000
Message-ID: <430636.patch.bafb9c0506b5@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/bafb9c0506b5d74ec11ed8533d49fa7aa2c93ad4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/calamares-nixos-extensions/src/CHANGES | 28 +++++++++++++++++++
 .../src/CMakeLists.txt                        |  2 +-
 2 files changed, 29 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES b/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES
new file mode 100644
index 000000000000..0772b0b6ead5
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/CHANGES
@@ -0,0 +1,28 @@
+<!-- SPDX-FileCopyrightText: no
+     SPDX-License-Identifier: CC0-1.0
+-->
+
+This is the changelog for Calamares-Extensions. For each release, the major
+changes and contributors are listed. Note that Calamares-Extensions does not
+have a historical changelog -- this log starts with version 1.0.0.
+
+
+# 1.1.0 (2021-01-04) #
+
+This release contains contributions from (alphabetically by first name):
+ - Oliver Smith
+
+Changes and new modules in this release:
+ - *mobile* module bugfixes
+ - *mobile* module SSH daemon can be disabled
+
+
+# 1.0.0 (2020-12-05) #
+
+This release contains contributions from (alphabetically by first name):
+ - Oliver Smith
+ - ShalokShalom
+
+Initial release of Calamares-Extensions as such, with one new module
+ - *mobile*, for PostmarketOS initial configuration
+
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
index aea23327c835..f38a11734992 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
@@ -26,7 +26,7 @@
 #
 cmake_minimum_required(VERSION 3.3 FATAL_ERROR)
 project(calamares-extensions
-    VERSION 1.0.0
+    VERSION 1.1.0
     LANGUAGES CXX
 )
 
