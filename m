From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.yourdfpy: 0.0.59 -> 0.0.60
Date: Sat, 24 Jan 2026 02:23:09 +0000
Message-ID: <483242.patch.2ee3b3d3a7a6@nixpkgs.nixlore.dev>
In-Reply-To: <483242@nixpkgs.nixlore.dev>
References: <483242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483242/commits/2ee3b3d3a7a6d101a72275b0329ff9b759bebec7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yourdfpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yourdfpy/default.nix b/pkgs/development/python-modules/yourdfpy/default.nix
index fa770f6a243e..d1b8bdda4a2e 100644
--- a/pkgs/development/python-modules/yourdfpy/default.nix
+++ b/pkgs/development/python-modules/yourdfpy/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "yourdfpy";
-  version = "0.0.59";
+  version = "0.0.60";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clemense";
     repo = "yourdfpy";
     tag = "v${version}";
-    hash = "sha256-9GSDD/RjLGlmuncyH97TqKZrPU8WpmbSKGT7sDKy9FA=";
+    hash = "sha256-tXFrwtxjLvHNxT/MhrAiV2CGcbKj1JRi/Yo8Qt6UBfk=";
   };
 
   build-system = [
