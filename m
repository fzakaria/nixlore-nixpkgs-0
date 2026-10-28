From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainers: remove vonixxx
Date: Wed, 28 Oct 2026 09:36:39 +0000
Message-ID: <579984.patch.cedbb815cceb@nixpkgs.nixlore.dev>
In-Reply-To: <579984@nixpkgs.nixlore.dev>
References: <579984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579984/commits/cedbb815ccebde2eddab67cc021d9a14cefe3fa2
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 maintainers/maintainer-list.nix  | 6 ------
 pkgs/by-name/wh/when/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f6edafc4cc9b..d6e06d95f5b3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -31200,12 +31200,6 @@
     githubId = 3413119;
     name = "Vonfry";
   };
-  vonixxx = {
-    email = "vonixxx@tuta.io";
-    github = "vonixxx";
-    githubId = 144771550;
-    name = "Luca Uricariu";
-  };
   voronind = {
     email = "hi@voronind.com";
     name = "Dmitry Voronin";
diff --git a/pkgs/by-name/wh/when/package.nix b/pkgs/by-name/wh/when/package.nix
index 4554caff5b97..a25b78b9a884 100644
--- a/pkgs/by-name/wh/when/package.nix
+++ b/pkgs/by-name/wh/when/package.nix
@@ -39,7 +39,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://www.lightandmatter.com/when/when.html";
     license = lib.licenses.gpl2Only;
     mainProgram = "when";
-    maintainers = with lib.maintainers; [ vonixxx ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
