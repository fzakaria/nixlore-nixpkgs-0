From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysam: 0.23.3 -> 0.24.1
Date: Thu, 05 Nov 2026 15:35:35 +0000
Message-ID: <583663.patch.000eebde619a@nixpkgs.nixlore.dev>
In-Reply-To: <583663@nixpkgs.nixlore.dev>
References: <583663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583663/commits/000eebde619ade38c65831ff7ff68f0390dc5d2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
index da739b495b11..2d99bb6c75b8 100644
--- a/pkgs/development/python-modules/pysam/default.nix
+++ b/pkgs/development/python-modules/pysam/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "pysam";
-  version = "0.23.3";
+  version = "0.24.1";
   pyproject = true;
 
   # Fetching from GitHub instead of PyPi cause the 0.13 src release on PyPi is
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "pysam-developers";
     repo = "pysam";
     tag = "v${version}";
-    hash = "sha256-yOLnfuGQW+j0nHy4MRlwurZMpeRHTGmQ9eLmihcAGoQ=";
+    hash = "sha256-e1NY6E9wrGQBA/4aHImrpZPjK6agxHymeydtwUsorsg=";
   };
 
   build-system = [
