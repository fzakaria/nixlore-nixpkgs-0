From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstatgrab: fix license
Date: Sun, 29 Nov 2026 19:44:55 +0000
Message-ID: <595190.patch.58697c8a76d7@nixpkgs.nixlore.dev>
In-Reply-To: <595190@nixpkgs.nixlore.dev>
References: <595190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595190/commits/58697c8a76d7cc690c9b30ec4bc75b23cdc2cf2a
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libstatgrab/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libstatgrab/package.nix b/pkgs/by-name/li/libstatgrab/package.nix
index e887756d4a24..3ebfd4cdf2be 100644
--- a/pkgs/by-name/li/libstatgrab/package.nix
+++ b/pkgs/by-name/li/libstatgrab/package.nix
@@ -21,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.i-scream.org/libstatgrab/";
     description = "Library that provides cross platforms access to statistics about the running system";
     maintainers = [ lib.maintainers.ameer ];
-    license = lib.licenses.gpl2;
+    license = lib.licenses.AND [
+      lib.licenses.lgpl21Plus
+      lib.licenses.gpl2Plus
+    ];
     platforms = lib.platforms.unix;
   };
 })
