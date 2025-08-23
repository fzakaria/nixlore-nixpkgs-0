From: "Oscar Molnar" <oscar@tymscar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Shortcat to v0.12.2
Date: Sat, 23 Aug 2025 23:33:31 +0000
Message-ID: <436314.patch.57b7eedc4e6c@nixpkgs.nixlore.dev>
In-Reply-To: <436314@nixpkgs.nixlore.dev>
References: <436314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436314/commits/57b7eedc4e6c980b7e0d38a4ac6383dd5def14f0
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shortcat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shortcat/package.nix b/pkgs/by-name/sh/shortcat/package.nix
index b8022c3fcc7a..7db89a9dd75e 100644
--- a/pkgs/by-name/sh/shortcat/package.nix
+++ b/pkgs/by-name/sh/shortcat/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "shortcat";
-  version = "0.11.4";
+  version = "0.12.2";
 
   src = fetchurl {
     url = "https://files.shortcat.app/releases/v${version}/Shortcat.zip";
-    sha256 = "sha256-0uhAGU5y98oOLAlM7Uu4dWyK85RfNR5c8z3U7LHi8g8=";
+    sha256 = "sha256-jmp9mBMYID0Zcu/o6ICYPS8QGHhSwcLz072jG3zR2mM=";
   };
 
   sourceRoot = "Shortcat.app";
