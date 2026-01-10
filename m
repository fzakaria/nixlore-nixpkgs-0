From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] teams/redcodelabs: drop
Date: Sat, 10 Jan 2026 23:00:05 +0000
Message-ID: <478849.patch.3f0e1cf7ac81@nixpkgs.nixlore.dev>
In-Reply-To: <478849@nixpkgs.nixlore.dev>
References: <478849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478849/commits/3f0e1cf7ac818300ffb4ba82341c896047c10b3b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix             | 8 --------
 pkgs/by-name/go/godspeed/package.nix  | 1 -
 pkgs/by-name/go/gosh/package.nix      | 1 -
 pkgs/by-name/sa/sammler/package.nix   | 1 -
 pkgs/by-name/sn/snowcrash/package.nix | 1 -
 5 files changed, 12 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index eefd601a8c1d..cc33c3de3349 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -858,14 +858,6 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
-  redcodelabs = {
-    members = [
-      unrooted
-    ];
-    scope = "Maintain Red Code Labs related packages and modules.";
-    shortName = "Red Code Labs";
-  };
-
   rocm = {
     github = "rocm";
   };
diff --git a/pkgs/by-name/go/godspeed/package.nix b/pkgs/by-name/go/godspeed/package.nix
index f07e8209dcd7..a56c0ca52524 100644
--- a/pkgs/by-name/go/godspeed/package.nix
+++ b/pkgs/by-name/go/godspeed/package.nix
@@ -31,7 +31,6 @@ buildGoModule rec {
     changelog = "https://github.com/redcode-labs/GodSpeed/releases/tag/${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
-    teams = [ lib.teams.redcodelabs ];
     mainProgram = "godspeed";
     broken = stdenv.hostPlatform.isDarwin;
   };
diff --git a/pkgs/by-name/go/gosh/package.nix b/pkgs/by-name/go/gosh/package.nix
index fe30e145947e..047eae776bf7 100644
--- a/pkgs/by-name/go/gosh/package.nix
+++ b/pkgs/by-name/go/gosh/package.nix
@@ -24,7 +24,6 @@ buildGoModule rec {
     homepage = "https://github.com/redcode-labs/GoSH";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
-    teams = [ lib.teams.redcodelabs ];
     mainProgram = "GoSH";
   };
 }
diff --git a/pkgs/by-name/sa/sammler/package.nix b/pkgs/by-name/sa/sammler/package.nix
index 80d9cfc1c93a..7d6866807892 100644
--- a/pkgs/by-name/sa/sammler/package.nix
+++ b/pkgs/by-name/sa/sammler/package.nix
@@ -26,6 +26,5 @@ buildGoModule rec {
     homepage = "https://github.com/redcode-labs/Sammler";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
-    teams = [ lib.teams.redcodelabs ];
   };
 }
diff --git a/pkgs/by-name/sn/snowcrash/package.nix b/pkgs/by-name/sn/snowcrash/package.nix
index 2a2de3416d7a..253c059d057f 100644
--- a/pkgs/by-name/sn/snowcrash/package.nix
+++ b/pkgs/by-name/sn/snowcrash/package.nix
@@ -29,7 +29,6 @@ buildGoModule rec {
     homepage = "https://github.com/redcode-labs/SNOWCRASH";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ fab ];
-    teams = [ lib.teams.redcodelabs ];
     mainProgram = "SNOWCRASH";
   };
 }
