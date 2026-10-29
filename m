From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.meson-python: add cacert to nativeCheckInputs
Date: Thu, 29 Oct 2026 23:24:50 +0000
Message-ID: <580722.patch.455142b581fa@nixpkgs.nixlore.dev>
In-Reply-To: <580722@nixpkgs.nixlore.dev>
References: <580722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580722/commits/455142b581faaad207e7ee4bdcccaff740965302
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meson-python/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index b618b5a5856a..34f98ce7fe5d 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -11,6 +11,7 @@
   pyproject-metadata,
 
   # tests
+  cacert,
   cmake,
   cython,
   gitMinimal,
@@ -42,6 +43,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    cacert
     cmake
     cython
     gitMinimal
