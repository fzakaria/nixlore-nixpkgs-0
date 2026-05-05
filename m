From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.appimage: 1.2.0 -> 2.0.1
Date: Tue, 05 May 2026 16:14:32 +0000
Message-ID: <516933.patch.54baa0186ff8@nixpkgs.nixlore.dev>
In-Reply-To: <516933@nixpkgs.nixlore.dev>
References: <516933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516933/commits/54baa0186ff8dd04caa2d3fdfa45cb621646d658
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/appimage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/appimage/default.nix b/pkgs/development/python-modules/appimage/default.nix
index 51038e0652e2..0f3a7c35af68 100644
--- a/pkgs/development/python-modules/appimage/default.nix
+++ b/pkgs/development/python-modules/appimage/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "appimage";
-  version = "1.2.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ssh-mitm";
     repo = "appimage";
     tag = finalAttrs.version;
-    hash = "sha256-aL0JcA6R2FUMcXykbXaSaUEz1ERs3iKh4c0cbRAClSY=";
+    hash = "sha256-QIwacwix/qM0/sjEuQsVUdX04aMkWy2lor8qHBALeso=";
   };
 
   build-system = [ hatchling ];
