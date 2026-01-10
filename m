From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: drop victormeriqui
Date: Sat, 10 Jan 2026 22:07:47 +0000
Message-ID: <478835.patch.25ee55d3c726@nixpkgs.nixlore.dev>
In-Reply-To: <478835@nixpkgs.nixlore.dev>
References: <478835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478835/commits/25ee55d3c726be56b31728adc10262e9db774e82
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive forever - was added in 2023, but never participated. Dropping
according to maintainer guidelines.
---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 29df4d5cdc6d..4ac9eadae6d6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27706,12 +27706,6 @@
     githubId = 116078858;
     keys = [ { fingerprint = "CDEA 7E04 69E3 0885 A754  4B05 0104 BC05 F41B 77B8"; } ];
   };
-  victormeriqui = {
-    name = "Victor Meriqui";
-    email = "victor.meriqui@ororatech.com";
-    github = "victormeriqui";
-    githubId = 1396008;
-  };
   videl = {
     email = "thibaut.smith@mailbox.org";
     github = "videl";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7b95a1030df9..eedee5e7157b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -798,7 +798,6 @@ with lib.maintainers;
     # Edits to this list should only be done by an already existing member.
     members = [
       kip93
-      victormeriqui
     ];
   };
 
