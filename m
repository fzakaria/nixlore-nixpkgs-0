From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: 1.9.0-Jumbo-1-unstable-2026-05-31 -> 1.9.0-Jumbo-1-unstable-2026-06-07
Date: Tue, 09 Jun 2026 21:33:18 +0000
Message-ID: <530092.patch.65a2c5508bff@nixpkgs.nixlore.dev>
In-Reply-To: <530092@nixpkgs.nixlore.dev>
References: <530092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530092/commits/65a2c5508bffa19510c202b7cb61f8cb10a45e65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/john/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index 9c216258523e..ffb0d96558b1 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation {
   pname = "john";
-  version = "1.9.0-Jumbo-1-unstable-2026-05-31";
+  version = "1.9.0-Jumbo-1-unstable-2026-06-07";
 
   src = fetchFromGitHub {
     owner = "openwall";
     repo = "john";
-    rev = "776889036312637dd97584da68af196e2a2c93ea";
-    hash = "sha256-JRQN5NJMCvRDjzXql06Pqy7xEwA8peMCeB4nCedhAvE=";
+    rev = "309326510e585c7a1340dab2e475c2ebfa6295aa";
+    hash = "sha256-9bk5Icnm7PgQdSVrAKWHaKN0POctVKbofR7Aa9T2fXE=";
   };
 
   patches = lib.optionals withOpenCL [
