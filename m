From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rembg: 2.0.67 -> 2.0.68
Date: Fri, 21 Nov 2025 05:36:55 +0000
Message-ID: <463644.patch.b9cf80e3a0a9@nixpkgs.nixlore.dev>
In-Reply-To: <463644@nixpkgs.nixlore.dev>
References: <463644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463644/commits/b9cf80e3a0a9ad6e7fadf6da44c06f9c32ef2e19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rembg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rembg/default.nix b/pkgs/development/python-modules/rembg/default.nix
index 9e8a5554e3f0..6cde828d7248 100644
--- a/pkgs/development/python-modules/rembg/default.nix
+++ b/pkgs/development/python-modules/rembg/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "rembg";
-  version = "2.0.67";
+  version = "2.0.68";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danielgatis";
     repo = "rembg";
     tag = "v${version}";
-    hash = "sha256-QHx1qa1tErneLC1H6df6mTbKTWPh3BzJUqeE65D2c4E=";
+    hash = "sha256-XFu0bRgr+oelvjfoyxqHFPquwfala+tt6Qzvih7QsWY=";
   };
 
   build-system = [
