From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlite: use blessing license
Date: Fri, 07 Aug 2026 09:37:41 +0000
Message-ID: <550129.patch.f47a3818e1dc@nixpkgs.nixlore.dev>
In-Reply-To: <550129@nixpkgs.nixlore.dev>
References: <550129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550129/commits/f47a3818e1dc9366830f44f9ba6d1ffa22ffabe9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://sqlite.org/src/artifact/df5091916dbb40e6
---
 pkgs/development/libraries/sqlite/default.nix | 2 +-
 pkgs/development/libraries/sqlite/tools.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 07ebaf36371c..bfa23d2bd05b 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -161,7 +161,7 @@ stdenv.mkDerivation rec {
     description = "Self-contained, serverless, zero-configuration, transactional SQL database engine";
     downloadPage = "https://sqlite.org/download.html";
     homepage = "https://www.sqlite.org/";
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.blessing;
     mainProgram = "sqlite3";
     maintainers = with lib.maintainers; [ np ];
     teams = [ lib.teams.security-review ];
diff --git a/pkgs/development/libraries/sqlite/tools.nix b/pkgs/development/libraries/sqlite/tools.nix
index dfbcad20cad9..8ff4f5555116 100644
--- a/pkgs/development/libraries/sqlite/tools.nix
+++ b/pkgs/development/libraries/sqlite/tools.nix
@@ -39,7 +39,7 @@ let
       meta = {
         inherit description homepage mainProgram;
         downloadPage = "http://sqlite.org/download.html";
-        license = lib.licenses.publicDomain;
+        license = lib.licenses.blessing;
         maintainers = with lib.maintainers; [ johnazoidberg ];
         platforms = lib.platforms.unix;
       };
