From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/58] ssrc: correct license to LGPL-2.1-only
Date: Sat, 26 Sep 2026 23:28:54 +0000
Message-ID: <567277.patch.006eb1cc447d@nixpkgs.nixlore.dev>
In-Reply-To: <567277@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277/commits/006eb1cc447d0fa106f3f1f083f148354ccb8ca7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssrc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ss/ssrc/package.nix b/pkgs/by-name/ss/ssrc/package.nix
index 72ab5276f954..1f2a25a06e5c 100644
--- a/pkgs/by-name/ss/ssrc/package.nix
+++ b/pkgs/by-name/ss/ssrc/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     version = finalAttrs.version;
     homepage = "https://shibatch.sourceforge.net/";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.lgpl21Only;
     platforms = lib.platforms.linux;
   };
 })
