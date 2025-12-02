From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] maintainers: drop uri-canva
Date: Tue, 02 Dec 2025 20:48:35 +0000
Message-ID: <467259.patch.20011978ff07@nixpkgs.nixlore.dev>
In-Reply-To: <467259@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259/commits/20011978ff07a647f29144a5e66b2d9714bcf3f7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reacted to 0 out of 15 maintainer pings in the least 180 days.

Commit bit was recently removed for inactivity.
---
 maintainers/github-teams.json                               | 4 +---
 maintainers/maintainer-list.nix                             | 6 ------
 maintainers/team-list.nix                                   | 1 -
 pkgs/by-name/ba/bazel-buildtools/package.nix                | 1 -
 pkgs/by-name/ed/editorconfig-checker/package.nix            | 1 -
 .../python-modules/algebraic-data-types/default.nix         | 1 -
 pkgs/tools/misc/opentelemetry-collector/releases.nix        | 1 -
 7 files changed, 1 insertion(+), 14 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 4d16d9dbd75e..578c91d2008b 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -49,8 +49,7 @@
       "ethercrow": 222467,
       "groodt": 343415,
       "kalbasit": 87115,
-      "mboes": 51356,
-      "uri-canva": 33242106
+      "mboes": 51356
     },
     "name": "Bazel"
   },
@@ -259,7 +258,6 @@
       "thefloweringash": 42933,
       "tricktron": 16036882,
       "uncenter": 47499684,
-      "uri-canva": 33242106,
       "usertam": 22500027,
       "veprbl": 245573,
       "viraptor": 188063,
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 56c3b743c420..b34d12288cc2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27176,12 +27176,6 @@
     githubId = 771193;
     name = "Matej Urbas";
   };
-  uri-canva = {
-    email = "uri@canva.com";
-    github = "uri-canva";
-    githubId = 33242106;
-    name = "Uri Baghin";
-  };
   urlordjames = {
     email = "urlordjames@gmail.com";
     github = "urlordjames";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 96b132615084..414173027bc7 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -79,7 +79,6 @@ with lib.maintainers;
   bazel = {
     members = [
       mboes
-      uri-canva
       cbley
       olebedev
       groodt
diff --git a/pkgs/by-name/ba/bazel-buildtools/package.nix b/pkgs/by-name/ba/bazel-buildtools/package.nix
index b75df275c641..22c6bf019ee2 100644
--- a/pkgs/by-name/ba/bazel-buildtools/package.nix
+++ b/pkgs/by-name/ba/bazel-buildtools/package.nix
@@ -41,7 +41,6 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       elasticdog
-      uri-canva
     ];
     teams = [ lib.teams.bazel ];
   };
diff --git a/pkgs/by-name/ed/editorconfig-checker/package.nix b/pkgs/by-name/ed/editorconfig-checker/package.nix
index bb1e5400dc1b..4c846ebe7329 100644
--- a/pkgs/by-name/ed/editorconfig-checker/package.nix
+++ b/pkgs/by-name/ed/editorconfig-checker/package.nix
@@ -42,7 +42,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://editorconfig-checker.github.io/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      uri-canva
       zowoq
     ];
   };
diff --git a/pkgs/development/python-modules/algebraic-data-types/default.nix b/pkgs/development/python-modules/algebraic-data-types/default.nix
index e247c3b3f018..25b6a47366a8 100644
--- a/pkgs/development/python-modules/algebraic-data-types/default.nix
+++ b/pkgs/development/python-modules/algebraic-data-types/default.nix
@@ -39,6 +39,5 @@ buildPythonPackage rec {
     description = "Algebraic data types for Python";
     homepage = "https://github.com/jspahrsummers/adt";
     license = licenses.mit;
-    maintainers = with maintainers; [ uri-canva ];
   };
 }
diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
index dea4fe118699..0dd0d4510afc 100644
--- a/pkgs/tools/misc/opentelemetry-collector/releases.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/releases.nix
@@ -136,7 +136,6 @@ let
           '';
           license = licenses.asl20;
           maintainers = with maintainers; [
-            uri-canva
             jk
             zimbatm
           ];
