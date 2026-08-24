From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.comfy-angle: fix meta.homepage
Date: Mon, 24 Aug 2026 04:36:51 +0000
Message-ID: <555945.patch.05c43c795ee8@nixpkgs.nixlore.dev>
In-Reply-To: <555945@nixpkgs.nixlore.dev>
References: <555945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555945/commits/05c43c795ee8ea670df3f3a06080608762be75d1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/comfy-angle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/comfy-angle/default.nix b/pkgs/development/python-modules/comfy-angle/default.nix
index 021a0137d30e..f3b8183637b3 100644
--- a/pkgs/development/python-modules/comfy-angle/default.nix
+++ b/pkgs/development/python-modules/comfy-angle/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Redistributable ANGLE libraries";
-    homepage = "https://github.com/Comfy-Org/comfy-aimdo";
+    homepage = "https://github.com/Comfy-Org/comfy-angle";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
     inherit (comfyui.meta) maintainers;
