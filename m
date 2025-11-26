From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tango-database: 5.25 -> 5.26
Date: Wed, 26 Nov 2025 00:39:08 +0000
Message-ID: <465110.patch.4d0b22f3001d@nixpkgs.nixlore.dev>
In-Reply-To: <465110@nixpkgs.nixlore.dev>
References: <465110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465110/commits/4d0b22f3001d445eeaab7c71d5cbe8debdb46e01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-database/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tango-database/package.nix b/pkgs/by-name/ta/tango-database/package.nix
index b23b5e96cd01..8489a826a41a 100644
--- a/pkgs/by-name/ta/tango-database/package.nix
+++ b/pkgs/by-name/ta/tango-database/package.nix
@@ -17,14 +17,14 @@
 # See $out/share/tango/db/create_db.sh
 stdenv.mkDerivation rec {
   pname = "tango-database";
-  version = "5.25";
+  version = "5.26";
 
   src = fetchFromGitLab {
     owner = "tango-controls";
     repo = "TangoDatabase";
     tag = "Database-Release-${version}";
     fetchSubmodules = true;
-    hash = "sha256-hu2TIPxXyUtLK3bHFHuBYho23TGLkmsHfxEabsjsvmE=";
+    hash = "sha256-aI3p2Dw0EomZMfKQCSKdOYfc+MOBRPlOk/QSGNZitMs=";
   };
 
   nativeBuildInputs = [
