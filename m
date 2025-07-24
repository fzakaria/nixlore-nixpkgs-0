From: "ilsubyeega" <git@fmt.kr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove `ercao` from maintainer list
Date: Thu, 24 Jul 2025 04:54:01 +0000
Message-ID: <427961.patch.9b7213a7887e@nixpkgs.nixlore.dev>
In-Reply-To: <427961@nixpkgs.nixlore.dev>
References: <427961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427961/commits/9b7213a7887e5bddc29e1064c8da61bc684caf6e
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/NixOS/nixpkgs/pull/423149#issuecomment-3075285143
---
 maintainers/maintainer-list.nix         | 7 -------
 pkgs/by-name/fi/figma-agent/package.nix | 2 +-
 pkgs/by-name/fi/figma-linux/package.nix | 1 -
 3 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 585dc6fbb230..25581a3c077a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7609,13 +7609,6 @@
     githubId = 147284;
     name = "Jason Felice";
   };
-  ercao = {
-    email = "vip@ercao.cn";
-    github = "O8888";
-    githubId = 51725284;
-    name = "ercao";
-    keys = [ { fingerprint = "F3B0 36F7 B0CB 0964 3C12  D3C7 FFAB D125 7ECF 0889"; } ];
-  };
   erdnaxe = {
     email = "erdnaxe@crans.org";
     github = "erdnaxe";
diff --git a/pkgs/by-name/fi/figma-agent/package.nix b/pkgs/by-name/fi/figma-agent/package.nix
index a342a7e56348..bd92b4474b9f 100644
--- a/pkgs/by-name/fi/figma-agent/package.nix
+++ b/pkgs/by-name/fi/figma-agent/package.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/neetly/figma-agent-linux";
     description = "Figma Agent for Linux (a.k.a. Font Helper)";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ercao ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "figma-agent";
   };
 }
diff --git a/pkgs/by-name/fi/figma-linux/package.nix b/pkgs/by-name/fi/figma-linux/package.nix
index 8696d43cf162..7a8604b45c81 100644
--- a/pkgs/by-name/fi/figma-linux/package.nix
+++ b/pkgs/by-name/fi/figma-linux/package.nix
@@ -84,7 +84,6 @@ buildNpmPackage (finalAttrs: {
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      ercao
       kashw2
     ];
     mainProgram = "figma-linux";
