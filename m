From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] xe: switch license to cc0
Date: Wed, 27 Aug 2025 21:37:10 +0000
Message-ID: <437682.patch.32cc7d3c93a8@nixpkgs.nixlore.dev>
In-Reply-To: <437682@nixpkgs.nixlore.dev>
References: <437682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437682/commits/32cc7d3c93a8eb17534648bbe1d467d67f2605c7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/leahneukirchen/xe?tab=readme-ov-file#copyright
---
 pkgs/by-name/xe/xe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xe/xe/package.nix b/pkgs/by-name/xe/xe/package.nix
index 7e9ee62af433..7cafdd4b2932 100644
--- a/pkgs/by-name/xe/xe/package.nix
+++ b/pkgs/by-name/xe/xe/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Simple xargs and apply replacement";
     homepage = "https://github.com/leahneukirchen/xe";
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.cc0;
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.pbsds ];
     mainProgram = "xe";
