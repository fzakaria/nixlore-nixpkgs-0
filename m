From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.timescaledb-apache: 2.32.1 -> 2.32.2
Date: Sun, 06 Dec 2026 16:11:03 +0000
Message-ID: <598361.patch.024ab03b6999@nixpkgs.nixlore.dev>
In-Reply-To: <598361@nixpkgs.nixlore.dev>
References: <598361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598361/commits/024ab03b6999c58579102a4a43bff751c7fba22b
X-GitHub-Login: munnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff866cfb4d7433a434bee32706eb5db8319e06d5)
---
 pkgs/servers/sql/postgresql/ext/timescaledb.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
index 8f51f52ffba0..4119a517838b 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -13,13 +13,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "timescaledb${lib.optionalString (!enableUnfree) "-apache"}";
-  version = "2.32.1";
+  version = "2.32.2";
 
   src = fetchFromGitHub {
     owner = "timescale";
     repo = "timescaledb";
     tag = finalAttrs.version;
-    hash = "sha256-UzYCXd+F4pVC1q1gmrU1OakgLDYxO3mu6TkZnuAKuAg=";
+    hash = "sha256-C5qNfrIGlGiN3AMjBbuVfrGrOI/DQZaN+fTAVWoqfh4=";
   };
 
   nativeBuildInputs = [ cmake ];
