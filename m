From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb-galera: 26.4.24 -> 26.4.27
Date: Sun, 07 Jun 2026 08:33:44 +0000
Message-ID: <529066.patch.4996773caf9f@nixpkgs.nixlore.dev>
In-Reply-To: <529066@nixpkgs.nixlore.dev>
References: <529066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529066/commits/4996773caf9ff946bf6393755e5f8aaec8559e37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mariadb-galera/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mariadb-galera/package.nix b/pkgs/by-name/ma/mariadb-galera/package.nix
index c85fdb37bc4a..c43cc4e04430 100644
--- a/pkgs/by-name/ma/mariadb-galera/package.nix
+++ b/pkgs/by-name/ma/mariadb-galera/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mariadb-galera";
-  version = "26.4.24";
+  version = "26.4.27";
 
   src = fetchFromGitHub {
     owner = "codership";
     repo = "galera";
     tag = "release_${finalAttrs.version}";
-    hash = "sha256-mpf+YY0m+UwvemdZt6SfRP9IJlq5IZtlOJMucADc1oM=";
+    hash = "sha256-Z1UtNM7HPcbFMr35JVJZCxPl43ZQxy+eBkiQFoVmFhY=";
     fetchSubmodules = true;
   };
 
