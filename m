From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.highdicom: 0.29.0 -> 0.29.1
Date: Fri, 11 Dec 2026 08:52:02 +0000
Message-ID: <600684.patch.0430ac54c580@nixpkgs.nixlore.dev>
In-Reply-To: <600684@nixpkgs.nixlore.dev>
References: <600684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600684/commits/0430ac54c580980da4a3aa5473f0002892df1b61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/highdicom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index d548d7b4d893..61b2709da4b5 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "highdicom";
-  version = "0.29.0";
+  version = "0.29.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ImagingDataCommons";
     repo = "highdicom";
     tag = "v${version}";
-    hash = "sha256-m1Es8kKM7Mjv0mJAxUsXHqbGt3sxRaJ7jOto/s0jhQg=";
+    hash = "sha256-UINrEL5QuGS+H07fVMVvm1AlyXJK+ie9OI4Zwl6UCaE=";
   };
 
   build-system = [
