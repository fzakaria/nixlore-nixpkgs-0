From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove dritter
Date: Tue, 21 Apr 2026 20:31:11 +0000
Message-ID: <512182.patch.bb846a3692a8@nixpkgs.nixlore.dev>
In-Reply-To: <512182@nixpkgs.nixlore.dev>
References: <512182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512182/commits/bb846a3692a886a7b236343fc8e6a39a33c09612
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                       | 6 ------
 pkgs/applications/editors/jetbrains/ides/phpstorm.nix | 5 +----
 pkgs/by-name/en/enpass/package.nix                    | 5 +----
 3 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cd8b9ec17930..71d7fd1ffdaf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7234,12 +7234,6 @@
     githubId = 187309685;
     name = "Drew Council";
   };
-  dritter = {
-    email = "dritter03@googlemail.com";
-    github = "dritter";
-    githubId = 1544760;
-    name = "Dominik Ritter";
-  };
   drperceptron = {
     github = "drperceptron";
     githubId = 92106371;
diff --git a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
index 8fc96148791c..8351589dde10 100644
--- a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
@@ -54,10 +54,7 @@ mkJetBrainsProduct {
     homepage = "https://www.jetbrains.com/phpstorm/";
     description = "PHP IDE from JetBrains";
     longDescription = "PhpStorm provides an editor for PHP, HTML and JavaScript with on-the-fly code analysis, error prevention and automated refactorings for PHP and JavaScript code.";
-    maintainers = with lib.maintainers; [
-      dritter
-      tymscar
-    ];
+    maintainers = with lib.maintainers; [ tymscar ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/en/enpass/package.nix b/pkgs/by-name/en/enpass/package.nix
index 55b21ee2a309..4628e42d3d3f 100644
--- a/pkgs/by-name/en/enpass/package.nix
+++ b/pkgs/by-name/en/enpass/package.nix
@@ -100,10 +100,7 @@ let
         "x86_64-linux"
         "i686-linux"
       ];
-      maintainers = with lib.maintainers; [
-        ewok
-        dritter
-      ];
+      maintainers = with lib.maintainers; [ ewok ];
     };
 
     nativeBuildInputs = [ makeWrapper ];
