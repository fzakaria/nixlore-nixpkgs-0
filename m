From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] lnxlink: drop __structuredAttrs, now the buildPythonPackage default
Date: Tue, 06 Oct 2026 03:41:35 +0000
Message-ID: <570735.patch.6f9171208aaf@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735/commits/6f9171208aaf8c2238739b4d4555a91a7f73957c
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnxlink/package.nix                             | 1 -
 pkgs/development/python-modules/dbus-idle/default.nix           | 1 -
 pkgs/development/python-modules/dbus-mediaplayer/default.nix    | 1 -
 pkgs/development/python-modules/dbus-networkdevices/default.nix | 1 -
 pkgs/development/python-modules/dbus-notification/default.nix   | 1 -
 pkgs/development/python-modules/nvitop/default.nix              | 1 -
 pkgs/development/python-modules/nvsmi/default.nix               | 1 -
 pkgs/development/python-modules/pyamdgpuinfo/default.nix        | 1 -
 pkgs/development/python-modules/xlib-hotkeys/default.nix        | 1 -
 9 files changed, 9 deletions(-)

diff --git a/pkgs/by-name/ln/lnxlink/package.nix b/pkgs/by-name/ln/lnxlink/package.nix
index cc5a7c98608d..25e6037602f6 100644
--- a/pkgs/by-name/ln/lnxlink/package.nix
+++ b/pkgs/by-name/ln/lnxlink/package.nix
@@ -15,7 +15,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "lnxlink";
   version = "2026.9.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bkbilly";
diff --git a/pkgs/development/python-modules/dbus-idle/default.nix b/pkgs/development/python-modules/dbus-idle/default.nix
index 6018e78500ac..4b780ca026e7 100644
--- a/pkgs/development/python-modules/dbus-idle/default.nix
+++ b/pkgs/development/python-modules/dbus-idle/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage (finalAttrs: {
   pname = "dbus-idle";
   version = "2026.9.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bkbilly";
diff --git a/pkgs/development/python-modules/dbus-mediaplayer/default.nix b/pkgs/development/python-modules/dbus-mediaplayer/default.nix
index a1b9a5be074c..6f62a61f5b16 100644
--- a/pkgs/development/python-modules/dbus-mediaplayer/default.nix
+++ b/pkgs/development/python-modules/dbus-mediaplayer/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage (finalAttrs: {
   pname = "dbus-mediaplayer";
   version = "2026.7.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bkbilly";
diff --git a/pkgs/development/python-modules/dbus-networkdevices/default.nix b/pkgs/development/python-modules/dbus-networkdevices/default.nix
index 9d624a6e783d..d488b153e6f5 100644
--- a/pkgs/development/python-modules/dbus-networkdevices/default.nix
+++ b/pkgs/development/python-modules/dbus-networkdevices/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage (finalAttrs: {
   pname = "dbus-networkdevices";
   version = "2026.7.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bkbilly";
diff --git a/pkgs/development/python-modules/dbus-notification/default.nix b/pkgs/development/python-modules/dbus-notification/default.nix
index 3496cb136d37..163e6f73eb76 100644
--- a/pkgs/development/python-modules/dbus-notification/default.nix
+++ b/pkgs/development/python-modules/dbus-notification/default.nix
@@ -17,7 +17,6 @@ buildPythonPackage (finalAttrs: {
   pname = "dbus-notification";
   version = "2026.7.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bkbilly";
diff --git a/pkgs/development/python-modules/nvitop/default.nix b/pkgs/development/python-modules/nvitop/default.nix
index eb4df6cfe725..d77ffb6efc48 100644
--- a/pkgs/development/python-modules/nvitop/default.nix
+++ b/pkgs/development/python-modules/nvitop/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage (finalAttrs: {
   pname = "nvitop";
   version = "1.7.2";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "XuehaiPan";
diff --git a/pkgs/development/python-modules/nvsmi/default.nix b/pkgs/development/python-modules/nvsmi/default.nix
index f8aceafd0988..467fe465f46e 100644
--- a/pkgs/development/python-modules/nvsmi/default.nix
+++ b/pkgs/development/python-modules/nvsmi/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage (finalAttrs: {
   pname = "nvsmi";
   version = "0.4.2";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pmav99";
diff --git a/pkgs/development/python-modules/pyamdgpuinfo/default.nix b/pkgs/development/python-modules/pyamdgpuinfo/default.nix
index e86369bc0f72..1af592bbd057 100644
--- a/pkgs/development/python-modules/pyamdgpuinfo/default.nix
+++ b/pkgs/development/python-modules/pyamdgpuinfo/default.nix
@@ -15,7 +15,6 @@ buildPythonPackage (finalAttrs: {
   pname = "pyamdgpuinfo";
   version = "2.1.8";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mark9064";
diff --git a/pkgs/development/python-modules/xlib-hotkeys/default.nix b/pkgs/development/python-modules/xlib-hotkeys/default.nix
index 6cd9b6f593af..d1aad53bfada 100644
--- a/pkgs/development/python-modules/xlib-hotkeys/default.nix
+++ b/pkgs/development/python-modules/xlib-hotkeys/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage (finalAttrs: {
   pname = "xlib-hotkeys";
   version = "2024.3.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bkbilly";
