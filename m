From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] teams/iog: drop
Date: Sat, 10 Jan 2026 21:17:52 +0000
Message-ID: <478823.patch.01b4dafd088e@nixpkgs.nixlore.dev>
In-Reply-To: <478823@nixpkgs.nixlore.dev>
References: <478823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478823/commits/01b4dafd088ee8ea9e4da9a6f9eaea5a5f9540ba
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                | 8 --------
 pkgs/by-name/bo/book-summary/package.nix | 1 -
 pkgs/by-name/da/damon/package.nix        | 1 -
 3 files changed, 10 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 77beb26f3339..e99bd8d07139 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -499,14 +499,6 @@ with lib.maintainers;
     shortName = "Infisical";
   };
 
-  iog = {
-    members = [
-      cleverca22
-    ];
-    scope = "Input-Output Global employees, which maintain critical software";
-    shortName = "Input-Output Global employees";
-  };
-
   java = {
     github = "java";
     enableFeatureFreezePing = true;
diff --git a/pkgs/by-name/bo/book-summary/package.nix b/pkgs/by-name/bo/book-summary/package.nix
index 4d21bcc3e673..af508d86bee9 100644
--- a/pkgs/by-name/bo/book-summary/package.nix
+++ b/pkgs/by-name/bo/book-summary/package.nix
@@ -20,6 +20,5 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "book-summary";
     homepage = "https://github.com/dvogt23/book-summary";
     license = lib.licenses.mit;
-    teams = with lib.teams; [ iog ];
   };
 }
diff --git a/pkgs/by-name/da/damon/package.nix b/pkgs/by-name/da/damon/package.nix
index 1b3eddea5e89..2e59ca9977e0 100644
--- a/pkgs/by-name/da/damon/package.nix
+++ b/pkgs/by-name/da/damon/package.nix
@@ -21,7 +21,6 @@ buildGoModule {
     homepage = "https://github.com/hashicorp/damon";
     license = lib.licenses.mpl20;
     description = "Terminal UI (TUI) for HashiCorp Nomad";
-    teams = [ lib.teams.iog ];
     mainProgram = "damon";
   };
 }
