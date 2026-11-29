From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psqlodbc: 18.00.0006 -> 18.00.0007
Date: Sun, 29 Nov 2026 13:05:00 +0000
Message-ID: <595028.patch.419cd6dd4dcc@nixpkgs.nixlore.dev>
In-Reply-To: <595028@nixpkgs.nixlore.dev>
References: <595028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595028/commits/419cd6dd4dcc5ae9788ba82e9c56e8c74cd464ef
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://odbc.postgresql.org/changelog/#18000007
---
 pkgs/by-name/ps/psqlodbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
index 53d2b56bc924..8373d5d4bebb 100644
--- a/pkgs/by-name/ps/psqlodbc/package.nix
+++ b/pkgs/by-name/ps/psqlodbc/package.nix
@@ -18,13 +18,13 @@ assert lib.xor withLibiodbc withUnixODBC;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "psqlodbc";
-  version = "18.00.0006";
+  version = "18.00.0007";
 
   src = fetchFromGitHub {
     owner = "postgresql-interfaces";
     repo = "psqlodbc";
     tag = "REL-${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-gQQzusGCodqyCXbBqSxIpbtNqd9YSjbETOdf6o+NPe4=";
+    hash = "sha256-SFsUYGjVpKdA0pmEuWuf6HNG/H+2c23eVnaduOJ7nZU=";
   };
 
   buildInputs = [
