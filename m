From: "BigBoggle" <zekeboggs10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add BigBoggle
Date: Thu, 23 Apr 2026 00:33:19 +0000
Message-ID: <512600.patch.9b5c09f659f5@nixpkgs.nixlore.dev>
In-Reply-To: <512600@nixpkgs.nixlore.dev>
References: <512600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512600/commits/9b5c09f659f58cfa4f5ccad2a81457594f237aa5
X-GitHub-Login: BigBoggle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 6 ++++++
 pkgs/by-name/ma/material-black-colors/package.nix | 4 +++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cd8b9ec17930..c9615e5b2493 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3480,6 +3480,12 @@
     githubId = 28444296;
     name = "Benjamin Hougland";
   };
+  bigboggle = {
+    email = "zekeboggs10@gmail.com";
+    github = "BigBoggle";
+    githubId = 94147496;
+    name = "Zeke Boggs";
+  };
   billewanick = {
     email = "bill@ewanick.com";
     github = "billewanick";
diff --git a/pkgs/by-name/ma/material-black-colors/package.nix b/pkgs/by-name/ma/material-black-colors/package.nix
index 4412a4b73f01..c8e99075f1f1 100644
--- a/pkgs/by-name/ma/material-black-colors/package.nix
+++ b/pkgs/by-name/ma/material-black-colors/package.nix
@@ -63,7 +63,9 @@ lib.checkListOfEnum "${pname}: color variants" colorVariantList colorVariants
     meta = {
       description = "Material Black Colors icons";
       homepage = "https://github.com/rtlewis88/rtl88-Themes/tree/material-black-COLORS";
-      maintainers = [ ];
+      maintainers = with lib.maintainers; [
+        bigboggle
+      ];
       platforms = lib.platforms.all;
       license = with lib.licenses; [
         gpl3Plus
