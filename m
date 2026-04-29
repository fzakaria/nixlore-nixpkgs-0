From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] global: fix link to changelog
Date: Wed, 29 Apr 2026 11:03:56 +0000
Message-ID: <514711.patch.5093e7273577@nixpkgs.nixlore.dev>
In-Reply-To: <514711@nixpkgs.nixlore.dev>
References: <514711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514711/commits/5093e727357706df6630baff313c0cf47dc1cc7b
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/global/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/global/package.nix b/pkgs/by-name/gl/global/package.nix
index 43a1630067ef..447c653a1ea8 100644
--- a/pkgs/by-name/gl/global/package.nix
+++ b/pkgs/by-name/gl/global/package.nix
@@ -87,8 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
       peterhoeg
     ];
     platforms = lib.platforms.unix;
-    changelog = "https://cvs.savannah.gnu.org/viewvc/global/global/NEWS?view=markup&pathrev=VERSION-${
-      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }";
+    changelog = "https://www.gnu.org/software/global/whatsnew.html";
   };
 })
