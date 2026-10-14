From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] psqlodbc: 18.00.0004 -> 18.00.0005
Date: Wed, 14 Oct 2026 21:30:07 +0000
Message-ID: <574154.patch.e8ce72a5cd33@nixpkgs.nixlore.dev>
In-Reply-To: <574154@nixpkgs.nixlore.dev>
References: <574154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574154/commits/e8ce72a5cd33b9e797aa732e7e35f417e70d5d0a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/postgresql-interfaces/psqlodbc/releases/tag/REL-18_00_0005

Security: CVE-2026-109448
Fixes #573674

(cherry picked from commit 6c1ae520d9dcf7eff5cc762f044d863ded0e0d61)
---
 pkgs/by-name/ps/psqlodbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
index c19f767b8bc8..0321375dfd98 100644
--- a/pkgs/by-name/ps/psqlodbc/package.nix
+++ b/pkgs/by-name/ps/psqlodbc/package.nix
@@ -18,13 +18,13 @@ assert lib.xor withLibiodbc withUnixODBC;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "psqlodbc";
-  version = "18.00.0004";
+  version = "18.00.0005";
 
   src = fetchFromGitHub {
     owner = "postgresql-interfaces";
     repo = "psqlodbc";
     tag = "REL-${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-niK1LHMmywo3Wu97v+D72eP2eAQaIPldIar1hZUlyRs=";
+    hash = "sha256-eTTSMmV4HdhfvcswWhzXP5ZqsUD/TPpdYwjhAxtQsrs=";
   };
 
   buildInputs = [
