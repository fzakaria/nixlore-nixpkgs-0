From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] python3Packages.brotli: adopt
Date: Sun, 11 Jan 2026 18:46:12 +0000
Message-ID: <479113.patch.9050ae679d67@nixpkgs.nixlore.dev>
In-Reply-To: <479113@nixpkgs.nixlore.dev>
References: <479113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479113/commits/9050ae679d6789db7ceab299ba01a545c900ade3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brotli/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brotli/default.nix b/pkgs/development/python-modules/brotli/default.nix
index 6746fb5707fa..1f2ed960bf20 100644
--- a/pkgs/development/python-modules/brotli/default.nix
+++ b/pkgs/development/python-modules/brotli/default.nix
@@ -2,7 +2,6 @@
   lib,
   brotli,
   buildPythonPackage,
-  fetchFromGitHub,
   pkgconfig,
   pytestCheckHook,
   setuptools,
@@ -36,6 +35,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/google/brotli";
     description = "Generic-purpose lossless compression algorithm";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
   };
 }
