From: "Zirconium419122" <rasmus@liaskar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastchess: 1.4.0-alpha -> 1.5.0-alpha
Date: Thu, 11 Sep 2025 18:23:51 +0000
Message-ID: <442127.patch.4e0d9c307dbb@nixpkgs.nixlore.dev>
In-Reply-To: <442127@nixpkgs.nixlore.dev>
References: <442127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442127/commits/4e0d9c307dbb446a6579132eded82a405efa89e1
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastchess/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastchess/package.nix b/pkgs/by-name/fa/fastchess/package.nix
index 2c4d69075f33..33ff803c7070 100644
--- a/pkgs/by-name/fa/fastchess/package.nix
+++ b/pkgs/by-name/fa/fastchess/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastchess";
-  version = "1.4.0-alpha";
+  version = "1.5.0-alpha";
 
   src = fetchFromGitHub {
     owner = "Disservin";
     repo = "fastchess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fzNpanfeXk7eKftzcs5MIaDBvzumaMQIhhQ8IDFjwPQ=";
+    hash = "sha256-hpp10ioAh063LpZa5t2HCX+Fsr8Z6fhPIaTzMgtT1go=";
   };
 
   nativeBuildInputs = [
