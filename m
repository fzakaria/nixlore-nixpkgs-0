From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: drop invokes-su
Date: Sat, 10 Jan 2026 22:45:45 +0000
Message-ID: <478844.patch.abd6ddeea6e4@nixpkgs.nixlore.dev>
In-Reply-To: <478844@nixpkgs.nixlore.dev>
References: <478844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478844/commits/abd6ddeea6e4283ad134841952acd311be63fbdb
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2024. Dropping according to maintainer guidelines.
---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 34306201bac1..0939d2543903 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11273,12 +11273,6 @@
     name = "Antoine Labarussias";
     keys = [ { fingerprint = "5CB5 9AA0 D180 1997 2FB3  E0EC 943A 1DE9 372E BE4E"; } ];
   };
-  invokes-su = {
-    email = "nixpkgs-commits@deshaw.com";
-    github = "invokes-su";
-    githubId = 88038050;
-    name = "Souvik Sen";
-  };
   io12 = {
     github = "io12";
     githubId = 7348004;
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index e30102efbf5e..995239662b5f 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -193,7 +193,6 @@ with lib.maintainers;
     members = [
       de11n
       despsyched
-      invokes-su
     ];
     scope = "Group registration for D. E. Shaw employees who collectively maintain packages.";
     shortName = "D. E. Shaw employees";
