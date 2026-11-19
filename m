From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-system: 1.8.1 -> 1.9.0
Date: Thu, 19 Nov 2026 09:44:11 +0000
Message-ID: <590309.patch.bfd8b762e345@nixpkgs.nixlore.dev>
In-Reply-To: <590309@nixpkgs.nixlore.dev>
References: <590309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590309/commits/bfd8b762e345a4fde8f73dd4741206cb18b00a10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-system/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
index 5241fcfddf70..0a22ab83e277 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
@@ -18,7 +18,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-system";
-  version = "1.8.1";
+  version = "1.9.0";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-system";
     tag = finalAttrs.version;
-    hash = "sha256-mnQcCHYW0oCadmIE9ayjs3aZiCVQRuliQ0qWpQ22OFQ=";
+    hash = "sha256-ms3jDtQ0fYT1LQ/1KIx78wmn/FsnW7QviVlfltzlzj0=";
   };
 
   patches = [ ./patches/0001-gnu-install-dirs.patch ];
