From: "Benjamin Manuel" <ben@benmanuel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove bmanuel
Date: Tue, 23 Sep 2025 19:24:32 +0000
Message-ID: <445622.patch.b99d89d572d3@nixpkgs.nixlore.dev>
In-Reply-To: <445622@nixpkgs.nixlore.dev>
References: <445622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445622/commits/b99d89d572d323b39fba20dc8e879e446c0ddbc7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1e904b5db387485ecd60b92859c5842e2678fe0)
---
 maintainers/maintainer-list.nix       | 6 ------
 pkgs/by-name/co/copacetic/package.nix | 2 +-
 pkgs/by-name/ka/kanata/package.nix    | 5 +----
 3 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e8eca09ed921..b7a3eb462be1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3383,12 +3383,6 @@
     githubId = 52386117;
     name = "Blusk";
   };
-  bmanuel = {
-    name = "Benjamin Manuel";
-    email = "ben@benmanuel.com";
-    github = "bmanuel";
-    githubId = 3662307;
-  };
   bmilanov = {
     name = "Biser Milanov";
     email = "bmilanov11+nixpkgs@gmail.com";
diff --git a/pkgs/by-name/co/copacetic/package.nix b/pkgs/by-name/co/copacetic/package.nix
index c8b434f33a35..ea59d9723cac 100644
--- a/pkgs/by-name/co/copacetic/package.nix
+++ b/pkgs/by-name/co/copacetic/package.nix
@@ -62,6 +62,6 @@ buildGoModule rec {
     description = "Tool for directly patching vulnerabilities in container images";
     license = lib.licenses.asl20;
     mainProgram = "copa";
-    maintainers = with lib.maintainers; [ bmanuel ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
index 3e55565f3373..afffac3983bf 100644
--- a/pkgs/by-name/ka/kanata/package.nix
+++ b/pkgs/by-name/ka/kanata/package.nix
@@ -53,10 +53,7 @@ rustPlatform.buildRustPackage rec {
     description = "Tool to improve keyboard comfort and usability with advanced customization";
     homepage = "https://github.com/jtroo/kanata";
     license = licenses.lgpl3Only;
-    maintainers = with maintainers; [
-      bmanuel
-      linj
-    ];
+    maintainers = with maintainers; [ linj ];
     platforms = platforms.unix;
     mainProgram = "kanata";
   };
