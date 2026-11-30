From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixodbcDrivers.psql: 18.00.0006 -> 18.00.0008
Date: Mon, 30 Nov 2026 19:16:38 +0000
Message-ID: <595741.patch.0273a70b37f7@nixpkgs.nixlore.dev>
In-Reply-To: <595741@nixpkgs.nixlore.dev>
References: <595741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595741/commits/0273a70b37f7b847e55b064d7233ca8a7aa21cb9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 621d49ffaec0b9add80339f619058fb438e65d93)
---
 pkgs/by-name/ps/psqlodbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
index 53d2b56bc924..771771a17982 100644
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
