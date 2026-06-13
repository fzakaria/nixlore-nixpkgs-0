From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove olebedev
Date: Sat, 13 Jun 2026 12:21:32 +0000
Message-ID: <531347.patch.db922240e209@nixpkgs.nixlore.dev>
In-Reply-To: <531347@nixpkgs.nixlore.dev>
References: <531347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531347/commits/db922240e209ed8986f905091be8f9dad0618401
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 6 ------
 maintainers/team-list.nix         | 1 -
 pkgs/by-name/bk/bkyml/package.nix | 2 +-
 3 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 98a3cbacd816..de0c55b42ba2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20665,12 +20665,6 @@
     matrix = "@olduser101:matrix.org";
     name = "Nathan Gill";
   };
-  olebedev = {
-    email = "ole6edev@gmail.com";
-    github = "olebedev";
-    githubId = 848535;
-    name = "Oleg Lebedev";
-  };
   oleina = {
     email = "antholeinik@gmail.com";
     github = "antholeole";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d48fc406b57a..43dda493bac4 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -70,7 +70,6 @@ with lib.maintainers;
     members = [
       mboes
       cbley
-      olebedev
       groodt
       aherrmann
       ylecornec
diff --git a/pkgs/by-name/bk/bkyml/package.nix b/pkgs/by-name/bk/bkyml/package.nix
index e43574801c84..7a0c32d596d9 100644
--- a/pkgs/by-name/bk/bkyml/package.nix
+++ b/pkgs/by-name/bk/bkyml/package.nix
@@ -44,6 +44,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/joscha/bkyml";
     description = "CLI tool to generate a pipeline.yaml file for Buildkite on the fly";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ olebedev ];
+    maintainers = [ ];
   };
 })
