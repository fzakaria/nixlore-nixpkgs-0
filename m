From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixodbcDrivers.psql: 18.00.0006 -> 18.00.0008
Date: Mon, 30 Nov 2026 19:16:27 +0000
Message-ID: <595740.patch.7741bc9dfcf7@nixpkgs.nixlore.dev>
In-Reply-To: <595740@nixpkgs.nixlore.dev>
References: <595740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595740/commits/7741bc9dfcf792bc39f2cc48115069b4a8c7c81c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 621d49ffaec0b9add80339f619058fb438e65d93)
---
 pkgs/by-name/ps/psqlodbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
index bcd526fe9c1f..385085856200 100644
--- a/pkgs/by-name/ps/psqlodbc/package.nix
+++ b/pkgs/by-name/ps/psqlodbc/package.nix
@@ -18,13 +18,13 @@ assert lib.xor withLibiodbc withUnixODBC;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "psqlodbc";
-  version = "18.00.0006";
+  version = "18.00.0008";
 
   src = fetchFromGitHub {
     owner = "postgresql-interfaces";
     repo = "psqlodbc";
     tag = "REL-${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-gQQzusGCodqyCXbBqSxIpbtNqd9YSjbETOdf6o+NPe4=";
+    hash = "sha256-8Bt/hn0hM5D+6r4xfO9WSqLrzDVw62Egwxym43K6SlA=";
   };
 
   buildInputs = [
