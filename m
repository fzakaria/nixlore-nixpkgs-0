From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] bloodspilot-server: add maintainer iedame
Date: Fri, 17 Oct 2025 06:12:09 +0000
Message-ID: <452834.patch.4e812dbbdf79@nixpkgs.nixlore.dev>
In-Reply-To: <452834@nixpkgs.nixlore.dev>
References: <452834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452834/commits/4e812dbbdf7930f2eaad91539c1b1f3c40984e59
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloodspilot-server/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bloodspilot-server/package.nix b/pkgs/by-name/bl/bloodspilot-server/package.nix
index bae259847895..d7991a6a5e58 100644
--- a/pkgs/by-name/bl/bloodspilot-server/package.nix
+++ b/pkgs/by-name/bl/bloodspilot-server/package.nix
@@ -28,7 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "xpilots";
     homepage = "http://bloodspilot.sf.net/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ raskin ];
+    maintainers = with lib.maintainers; [
+      raskin
+      iedame
+    ];
     platforms = lib.platforms.linux;
   };
 })
