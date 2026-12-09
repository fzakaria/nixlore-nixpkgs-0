From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sslmate: 1.10.0 -> 1.10.1
Date: Wed, 09 Dec 2026 13:19:17 +0000
Message-ID: <599827.patch.13256a374eb5@nixpkgs.nixlore.dev>
In-Reply-To: <599827@nixpkgs.nixlore.dev>
References: <599827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599827/commits/13256a374eb5a86a20c694154a21a275b7b96a2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sslmate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sslmate/package.nix b/pkgs/by-name/ss/sslmate/package.nix
index 2d20853d8cc6..13eeedce5ba4 100644
--- a/pkgs/by-name/ss/sslmate/package.nix
+++ b/pkgs/by-name/ss/sslmate/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sslmate";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchurl {
     url = "https://packages.sslmate.com/other/sslmate-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-yjeK/CjFSjjymriVb41AWy0SSJ5mwPp6T+asyHaeX5E=";
+    sha256 = "sha256-k0+iqDq10oWR94/aJjvNu4cKKkCrq1a9zUJ8YaEuzWU=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
