From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] duckmarines: correct license
Date: Wed, 01 Oct 2025 18:03:38 +0000
Message-ID: <447796.patch.f3bd9335ddd8@nixpkgs.nixlore.dev>
In-Reply-To: <447796@nixpkgs.nixlore.dev>
References: <447796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447796/commits/f3bd9335ddd8f11cfd1887b5941c54f227aa45e5
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/du/duckmarines/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duckmarines/package.nix b/pkgs/by-name/du/duckmarines/package.nix
index d3bda6ffff96..6482d1928b2c 100644
--- a/pkgs/by-name/du/duckmarines/package.nix
+++ b/pkgs/by-name/du/duckmarines/package.nix
@@ -76,7 +76,20 @@ stdenv.mkDerivation rec {
     description = "Duck-themed action puzzle video game";
     platforms = lib.platforms.linux;
     hydraPlatforms = [ ];
-    license = lib.licenses.free;
+    license = with lib.licenses; [
+      # code
+      zlib
+
+      # assets
+      cc-by-sa-40
+      cc-by-nc-nd-40
+
+      # slam
+      mit
+
+      # tserial
+      unfree
+    ];
     downloadPage = "http://tangramgames.dk/games/duckmarines";
   };
 
