From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.bitsandbytes: add missing ninja build-system
Date: Wed, 13 May 2026 21:23:51 +0000
Message-ID: <519925.patch.710fac44d6d4@nixpkgs.nixlore.dev>
In-Reply-To: <519925@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925/commits/710fac44d6d4ba57492a642d2e7a6889a926968e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitsandbytes/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index b814a9825022..1f63860b7934 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -9,6 +9,7 @@
   cmake,
 
   # build-system
+  ninja,
   scikit-build-core,
   setuptools,
 
@@ -121,6 +122,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   build-system = [
+    ninja
     scikit-build-core
     setuptools
   ];
