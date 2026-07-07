From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop vlstill
Date: Tue, 07 Jul 2026 18:36:12 +0000
Message-ID: <539350.patch.27915daae97a@nixpkgs.nixlore.dev>
In-Reply-To: <539350@nixpkgs.nixlore.dev>
References: <539350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539350/commits/27915daae97aa0df8163139e17c9e7e9eb9dfa62
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                        | 6 ------
 pkgs/by-name/tm/tmpwatch/package.nix                   | 2 +-
 pkgs/development/libraries/unixODBCDrivers/default.nix | 2 +-
 3 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0b4a6908ad12..28a3712ae0c1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29593,12 +29593,6 @@
     githubId = 20145996;
     name = "Victor Fuentes";
   };
-  vlstill = {
-    email = "xstill@fi.muni.cz";
-    github = "vlstill";
-    githubId = 4070422;
-    name = "Vladimír Štill";
-  };
   vmandela = {
     email = "venkat.mandela@gmail.com";
     github = "vmandela";
diff --git a/pkgs/by-name/tm/tmpwatch/package.nix b/pkgs/by-name/tm/tmpwatch/package.nix
index bf211804239f..26f1e74de6cd 100644
--- a/pkgs/by-name/tm/tmpwatch/package.nix
+++ b/pkgs/by-name/tm/tmpwatch/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://pagure.io/tmpwatch";
     description = "Recursively searches through specified directories and removes files which have not been accessed in a specified period of time";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ vlstill ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "tmpwatch";
   };
diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 2cc05aa87349..9b76f6a8c622 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -161,7 +161,7 @@
       changelog = "http://www.ch-werner.de/sqliteodbc/html/index.html#changelog";
       license = lib.licenses.bsd2;
       platforms = lib.platforms.unix;
-      maintainers = with lib.maintainers; [ vlstill ];
+      maintainers = [ ];
     };
   };
 
