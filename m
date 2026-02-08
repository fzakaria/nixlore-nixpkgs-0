From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] convertall: add Luflosi as maintainer
Date: Sun, 08 Feb 2026 15:33:00 +0000
Message-ID: <488372.patch.177faa408c08@nixpkgs.nixlore.dev>
In-Reply-To: <488372@nixpkgs.nixlore.dev>
References: <488372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488372/commits/177faa408c0849f66acef98bf4b4a81033107dd1
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convertall/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/convertall/package.nix b/pkgs/by-name/co/convertall/package.nix
index 5059f507a1ee..b86365fef3e3 100644
--- a/pkgs/by-name/co/convertall/package.nix
+++ b/pkgs/by-name/co/convertall/package.nix
@@ -22,7 +22,9 @@ flutter329.buildFlutterApplication rec {
     description = "Graphical unit converter";
     mainProgram = "convertall";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      Luflosi
+    ];
     platforms = lib.platforms.linux;
   };
 }
