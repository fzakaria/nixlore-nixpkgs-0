From: "Givi" <gvtsvariani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pipr add givikuna as maintainer
Date: Fri, 06 Nov 2026 09:37:21 +0000
Message-ID: <583945.patch.530232ab6d43@nixpkgs.nixlore.dev>
In-Reply-To: <583945@nixpkgs.nixlore.dev>
References: <583945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583945/commits/530232ab6d436b43cbb7f903a49eae9d7608d264
X-GitHub-Login: givikuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pipr/package.nix b/pkgs/by-name/pi/pipr/package.nix
index 15aa297e7fc4..66048e2e2d1f 100644
--- a/pkgs/by-name/pi/pipr/package.nix
+++ b/pkgs/by-name/pi/pipr/package.nix
@@ -39,7 +39,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "pipr";
     homepage = "https://github.com/ElKowar/pipr";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ elkowar ];
+    maintainers = with lib.maintainers; [
+      elkowar
+      givkuna
+    ];
     platforms = lib.platforms.all;
   };
 })
