From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iowait: set license
Date: Mon, 04 May 2026 11:33:57 +0000
Message-ID: <516467.patch.0a1ce689eab8@nixpkgs.nixlore.dev>
In-Reply-To: <516467@nixpkgs.nixlore.dev>
References: <516467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516467/commits/0a1ce689eab8a4477f7a20266ef2faf7ec081a59
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://launchpad.net/python-iowait
---
 pkgs/development/python-modules/iowait/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/iowait/default.nix b/pkgs/development/python-modules/iowait/default.nix
index fe0a6a5f709a..d5be45de2e26 100644
--- a/pkgs/development/python-modules/iowait/default.nix
+++ b/pkgs/development/python-modules/iowait/default.nix
@@ -1,4 +1,8 @@
-{ buildPythonPackage, fetchPypi }:
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+}:
 
 buildPythonPackage rec {
   pname = "iowait";
@@ -13,5 +17,6 @@ buildPythonPackage rec {
   meta = {
     description = "Platform-independent module for I/O completion events";
     homepage = "https://launchpad.net/python-iowait";
+    license = lib.licenses.lgpl3Only;
   };
 }
