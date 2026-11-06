From: "Givi" <gvtsvariani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pipr: add givikuna as maintainer
Date: Fri, 06 Nov 2026 10:07:03 +0000
Message-ID: <583959.patch.0d2b127f4bea@nixpkgs.nixlore.dev>
In-Reply-To: <583959@nixpkgs.nixlore.dev>
References: <583959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583959/commits/0d2b127f4bea140f13b76155cd99af3c5a51e0e5
X-GitHub-Login: givikuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pipr/package.nix b/pkgs/by-name/pi/pipr/package.nix
index 15aa297e7fc4..fff5a60d3b6e 100644
--- a/pkgs/by-name/pi/pipr/package.nix
+++ b/pkgs/by-name/pi/pipr/package.nix
@@ -39,7 +39,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "pipr";
     homepage = "https://github.com/ElKowar/pipr";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ elkowar ];
+    maintainers = with lib.maintainers; [
+      elkowar
+      givikuna
+    ];
     platforms = lib.platforms.all;
   };
 })
