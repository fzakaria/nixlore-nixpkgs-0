From: "Rajdeep Singh" <radewala.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kooha: 2.2.4 -> 2.3.0
Date: Sun, 01 Feb 2026 18:20:18 +0000
Message-ID: <485986.patch.36abc6daccb8@nixpkgs.nixlore.dev>
In-Reply-To: <485986@nixpkgs.nixlore.dev>
References: <485986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485986/commits/36abc6daccb810372a573d98779b60095835d9f5
X-GitHub-Login: officialrajdeepsingh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kooha/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kooha/package.nix b/pkgs/by-name/ko/kooha/package.nix
index 306f3e2e477d..0052bd59d35c 100644
--- a/pkgs/by-name/ko/kooha/package.nix
+++ b/pkgs/by-name/ko/kooha/package.nix
@@ -23,18 +23,18 @@
 
 stdenv.mkDerivation rec {
   pname = "kooha";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "SeaDve";
     repo = "Kooha";
     rev = "v${version}";
-    hash = "sha256-Z+PMSV6fipfHBrqGS24SOgGJS173Vct12sVzCGZL0IA=";
+    hash = "sha256-Fdl6Oj5pXE/TLieQ03oCmlbHJJ2KDJmOgHXOeOp05Ys=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-3LYoNQquYbyiEd9ZXRr4UPIcl3gultsBYWCWaCYshwQ=";
+    hash = "sha256-GB70rsDfuqaUo39xGKporG8FJFFlmyiKA0JVEvgFzV0=";
   };
 
   nativeBuildInputs = [
