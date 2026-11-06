From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psqlodbc: 18.00.0005 -> 18.00.0006
Date: Fri, 06 Nov 2026 13:43:58 +0000
Message-ID: <584018.patch.e79f5408ee92@nixpkgs.nixlore.dev>
In-Reply-To: <584018@nixpkgs.nixlore.dev>
References: <584018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584018/commits/e79f5408ee92794cceef63dfeb8b6774f939f527
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/postgresql-interfaces/psqlodbc/blob/c2f7bbcd983e9b32345a0eed8be82901e182d875/docs/release.html#L13-L62

Resolves #583043

(cherry picked from commit 5fe2e3c12d3ec03d6007e43468224c40b970fff8)
---
 pkgs/by-name/ps/psqlodbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
index 0321375dfd98..bcd526fe9c1f 100644
--- a/pkgs/by-name/ps/psqlodbc/package.nix
+++ b/pkgs/by-name/ps/psqlodbc/package.nix
@@ -18,13 +18,13 @@ assert lib.xor withLibiodbc withUnixODBC;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "psqlodbc";
-  version = "18.00.0005";
+  version = "18.00.0006";
 
   src = fetchFromGitHub {
     owner = "postgresql-interfaces";
     repo = "psqlodbc";
     tag = "REL-${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-eTTSMmV4HdhfvcswWhzXP5ZqsUD/TPpdYwjhAxtQsrs=";
+    hash = "sha256-gQQzusGCodqyCXbBqSxIpbtNqd9YSjbETOdf6o+NPe4=";
   };
 
   buildInputs = [
