From: "Alexander Lampalzer" <sascha@localhost.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foxglove-studio: remove hydraPlatforms to fix the merge bot
Date: Wed, 21 Oct 2026 07:35:15 +0000
Message-ID: <576723.patch.b19eca8374e4@nixpkgs.nixlore.dev>
In-Reply-To: <576723@nixpkgs.nixlore.dev>
References: <576723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576723/commits/b19eca8374e4f21fb51fff01e9c44e70c5500ee9
X-GitHub-Login: sascha8a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxglove-studio/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
index f3b7c4ed760c..0117efdafb95 100644
--- a/pkgs/by-name/fo/foxglove-studio/package.nix
+++ b/pkgs/by-name/fo/foxglove-studio/package.nix
@@ -88,7 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ sascha8a ];
     platforms = [ "x86_64-linux" ];
-    hydraPlatforms = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
