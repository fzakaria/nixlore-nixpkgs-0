From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pickpack: 2.0.0 -> 2.0.0-1
Date: Tue, 24 Mar 2026 05:19:28 +0000
Message-ID: <502933.patch.1f47bda9e109@nixpkgs.nixlore.dev>
In-Reply-To: <502933@nixpkgs.nixlore.dev>
References: <502933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502933/commits/1f47bda9e109432494ded48288e59ae40a1ed919
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pickpack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pickpack/default.nix b/pkgs/development/python-modules/pickpack/default.nix
index 98a96749f592..bf22f672bee3 100644
--- a/pkgs/development/python-modules/pickpack/default.nix
+++ b/pkgs/development/python-modules/pickpack/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pickpack";
-  version = "2.0.0";
+  version = "2.0.0-1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anafvana";
     repo = "pickpack";
     rev = "v${version}";
-    hash = "sha256-IUIs+Cgl2fvjSougyVSzhmY2SeEYL2T2ODrBWBg3zZM=";
+    hash = "sha256-C3Nh8+9TEmTTGACC/LF/GWlVvgNMsOCkWviijku+gu0=";
   };
 
   build-system = [
