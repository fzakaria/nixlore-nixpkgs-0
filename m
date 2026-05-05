From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tesh: set license
Date: Tue, 05 May 2026 19:12:40 +0000
Message-ID: <516983.patch.0c86c139b156@nixpkgs.nixlore.dev>
In-Reply-To: <516983@nixpkgs.nixlore.dev>
References: <516983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516983/commits/0c86c139b1561781fa96ae6526e56953294d1a61
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/OceanSprint/tesh/blob/main/LICENSE
---
 pkgs/by-name/te/tesh/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tesh/package.nix b/pkgs/by-name/te/tesh/package.nix
index dc969dd93b8d..9a6eae86f6ec 100644
--- a/pkgs/by-name/te/tesh/package.nix
+++ b/pkgs/by-name/te/tesh/package.nix
@@ -1,4 +1,8 @@
-{ python3Packages, fetchFromGitHub }:
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
 
 let
   version = "0.3.2";
@@ -23,4 +27,8 @@ python3Packages.buildPythonPackage rec {
     pexpect
     distutils
   ];
+
+  meta = {
+    license = lib.licenses.mit;
+  };
 }
