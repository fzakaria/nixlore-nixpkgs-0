From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop abaldeau
Date: Wed, 21 Oct 2026 22:55:01 +0000
Message-ID: <577089.patch.3c811bfa01d2@nixpkgs.nixlore.dev>
In-Reply-To: <577089@nixpkgs.nixlore.dev>
References: <577089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577089/commits/3c811bfa01d29ae1bfb6c068350079a71bcc1c89
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since December 2020, see #576595.
---
 maintainers/maintainer-list.nix          | 6 ------
 pkgs/by-name/we/webstorm/package.nix     | 5 +----
 pkgs/data/fonts/font-awesome/default.nix | 5 +----
 3 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index edbb456f1e08..864a0da389b4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -516,12 +516,6 @@
     githubId = 202316;
     name = "Ashik Salahudeen";
   };
-  abaldeau = {
-    email = "andreas@baldeau.net";
-    github = "baldo";
-    githubId = 178750;
-    name = "Andreas Baldeau";
-  };
   abathur = {
     email = "travis.a.everett+nixpkgs@gmail.com";
     github = "abathur";
diff --git a/pkgs/by-name/we/webstorm/package.nix b/pkgs/by-name/we/webstorm/package.nix
index 9a19bb0fc69c..43b55fd0f13f 100644
--- a/pkgs/by-name/we/webstorm/package.nix
+++ b/pkgs/by-name/we/webstorm/package.nix
@@ -40,10 +40,7 @@ jetbrains.mkJetBrainsProduct {
     homepage = "https://www.jetbrains.com/webstorm/";
     description = "Web IDE from JetBrains";
     longDescription = "WebStorm provides an editor for HTML, JavaScript (incl. Node.js), and CSS with on-the-fly code analysis, error prevention and automated refactorings for JavaScript code.";
-    maintainers = with lib.maintainers; [
-      abaldeau
-      tymscar
-    ];
+    maintainers = with lib.maintainers; [ tymscar ];
     teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
diff --git a/pkgs/data/fonts/font-awesome/default.nix b/pkgs/data/fonts/font-awesome/default.nix
index eae5c5b8fe24..b91d02c985ec 100644
--- a/pkgs/data/fonts/font-awesome/default.nix
+++ b/pkgs/data/fonts/font-awesome/default.nix
@@ -35,10 +35,7 @@ let
         homepage = "https://fontawesome.com/";
         license = lib.licenses.ofl;
         platforms = lib.platforms.all;
-        maintainers = with lib.maintainers; [
-          abaldeau
-          johnazoidberg
-        ];
+        maintainers = with lib.maintainers; [ johnazoidberg ];
       };
     });
 in
