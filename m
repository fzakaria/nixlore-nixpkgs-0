From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nebula: 1.9.7 -> 1.10.0
Date: Sat, 06 Dec 2025 05:51:32 +0000
Message-ID: <468335.patch.f6fc251417b2@nixpkgs.nixlore.dev>
In-Reply-To: <468335@nixpkgs.nixlore.dev>
References: <468335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468335/commits/f6fc251417b20535911b3485707327245a55a780
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/slackhq/nebula/releases/tag/v1.10.0
(cherry picked from commit 4808e8d8c49afd5c0a087c6372855d1968bf3b1a)
---
 pkgs/by-name/ne/nebula/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nebula/package.nix b/pkgs/by-name/ne/nebula/package.nix
index 80ce794aec44..a14f18fa80be 100644
--- a/pkgs/by-name/ne/nebula/package.nix
+++ b/pkgs/by-name/ne/nebula/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "nebula";
-  version = "1.9.7";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "slackhq";
     repo = "nebula";
     tag = "v${version}";
-    hash = "sha256-U6PCHRSETkrA/nulTqIn9vvj3zks10kJ1k2syFsPMnM=";
+    hash = "sha256-p/2A1ZTBUPvrA8eAgLxjR7NSAfiIEkDcjX0Db8dCmfQ=";
   };
 
-  vendorHash = "sha256-oXhq+s5gDKPVClZpOzYi7BaYwcDqbCLBEO5BNGy9LJA=";
+  vendorHash = "sha256-rod6YDosI9nBf2v6Q/rw/fT9p9N8Zo/lu989UhyL8/s=";
 
   subPackages = [
     "cmd/nebula"
