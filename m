From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] eclipses.plugins.color-theme: fix homepage
Date: Sun, 20 Sep 2026 03:09:48 +0000
Message-ID: <565116.patch.05a696c92df8@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/05a696c92df8b4cae42065543eebe8370c54d8b0
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/plugins.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index fef09c0a3ca6..32e2c1cf9318 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -317,7 +317,7 @@ rec {
     };
 
     meta = {
-      homepage = "http://eclipsecolorthemes.org/";
+      homepage = "https://github.com/eclipse-color-theme/eclipse-color-theme";
       description = "Plugin to switch color themes conveniently and without side effects";
       sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
       license = lib.licenses.epl10;
