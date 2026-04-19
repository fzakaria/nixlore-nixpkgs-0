From: "zperlman" <zachperlman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.{lxmf,nomadnet,rns}: fix formatting
Date: Sun, 19 Apr 2026 04:52:31 +0000
Message-ID: <511308.patch.2c6b2306b9c0@nixpkgs.nixlore.dev>
In-Reply-To: <511308@nixpkgs.nixlore.dev>
References: <511308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511308/commits/2c6b2306b9c0fcc3c8889d3b4afd169a108346b0
X-GitHub-Login: zperlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lxmf/default.nix           | 25 ++++++-------
 .../python-modules/nomadnet/default.nix       | 35 ++++++++++---------
 .../python-modules/rns/default.nix            | 29 +++++++--------
 3 files changed, 46 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index a78e6610e676..620ad8a58373 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -1,14 +1,15 @@
-{ lib
-, buildPythonPackage
-, fetchurl
-, rns
-, pytestCheckHook
+{
+  lib,
+  buildPythonPackage,
+  fetchurl,
+  rns,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
-  pname   = "lxmf";
+  pname = "lxmf";
   version = "0.9.4";
-  format  = "wheel";
+  format = "wheel";
 
   src = fetchurl {
     url = "https://files.pythonhosted.org/packages/3b/b1/1f06fdfe6e6366781625802102b77180645fc9c04a358bc899ace7a07e31/lxmf-0.9.4-py3-none-any.whl";
@@ -23,10 +24,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Lightweight Extensible Message Format over Reticulum";
-    homepage    = "https://github.com/markqvist/LXMF";
-    changelog   = "https://github.com/markqvist/LXMF/releases/tag/${version}";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ ];
-    platforms   = platforms.unix;
+    homepage = "https://github.com/markqvist/LXMF";
+    changelog = "https://github.com/markqvist/LXMF/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = [ ];
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/nomadnet/default.nix b/pkgs/development/python-modules/nomadnet/default.nix
index 5b065029f6e1..310abaef7ea7 100644
--- a/pkgs/development/python-modules/nomadnet/default.nix
+++ b/pkgs/development/python-modules/nomadnet/default.nix
@@ -1,19 +1,20 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, setuptools
-, rns
-, lxmf
-, urwid
-, qrcode
-, msgpack
-, pytestCheckHook
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  rns,
+  lxmf,
+  urwid,
+  qrcode,
+  msgpack,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
-  pname   = "nomadnet";
+  pname = "nomadnet";
   version = "0.9.9";
-  format  = "setuptools";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
@@ -36,11 +37,11 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Off-grid, resilient mesh communication with strong encryption";
-    homepage    = "https://github.com/markqvist/NomadNet";
-    changelog   = "https://github.com/markqvist/NomadNet/releases/tag/${version}";
-    license     = licenses.gpl3Only;
-    maintainers = with maintainers; [ ];
-    platforms   = platforms.unix;
+    homepage = "https://github.com/markqvist/NomadNet";
+    changelog = "https://github.com/markqvist/NomadNet/releases/tag/${version}";
+    license = licenses.gpl3Only;
+    maintainers = [ ];
+    platforms = platforms.unix;
     mainProgram = "nomadnet";
   };
 }
diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index 6db4e84843f2..f2623d25b0f6 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -1,16 +1,17 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, setuptools
-, cryptography
-, pyserial
-, pytestCheckHook
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  cryptography,
+  pyserial,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
-  pname   = "rns";
+  pname = "rns";
   version = "1.1.6";
-  format  = "setuptools";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
@@ -30,10 +31,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Self-configuring, encrypted and resilient mesh networking stack";
-    homepage    = "https://reticulum.network";
-    changelog   = "https://github.com/markqvist/Reticulum/releases/tag/${version}";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ ];
-    platforms   = platforms.unix;
+    homepage = "https://reticulum.network";
+    changelog = "https://github.com/markqvist/Reticulum/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = [ ];
+    platforms = platforms.unix;
   };
 }
