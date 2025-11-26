From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.liblistenbrainz: 0.6.0 -> 0.6.1
Date: Wed, 26 Nov 2025 00:35:47 +0000
Message-ID: <465106.patch.006a2c28f7c7@nixpkgs.nixlore.dev>
In-Reply-To: <465106@nixpkgs.nixlore.dev>
References: <465106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465106/commits/006a2c28f7c783016d9ea763e64e0928d2812fec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/liblistenbrainz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/liblistenbrainz/default.nix b/pkgs/development/python-modules/liblistenbrainz/default.nix
index efa5e20e6892..867fc84fa7d5 100644
--- a/pkgs/development/python-modules/liblistenbrainz/default.nix
+++ b/pkgs/development/python-modules/liblistenbrainz/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "liblistenbrainz";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metabrainz";
     repo = "liblistenbrainz";
     tag = "v${version}";
-    hash = "sha256-mUw+x9SEHrPocZRdtazqInMGLBDv1KUR5/mmfF3CbVg=";
+    hash = "sha256-2/EUzkC+8u6SQZYstIqJnlWcz74f5UpuXh/r4ImNd0g=";
   };
 
   build-system = [
