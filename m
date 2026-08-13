From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clamav: 1.4.4 -> 1.4.6
Date: Thu, 13 Aug 2026 09:14:20 +0000
Message-ID: <552218.patch.d6cfcc043598@nixpkgs.nixlore.dev>
In-Reply-To: <552218@nixpkgs.nixlore.dev>
References: <552218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552218/commits/d6cfcc04359842a3a275a7f685cf6de55b04b0c7
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: 26.05 uses the LTS release of clamav, while unstable uses the latest version
---
 pkgs/by-name/cl/clamav/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clamav/package.nix b/pkgs/by-name/cl/clamav/package.nix
index 0e95015b615f..3c265cabd6ff 100644
--- a/pkgs/by-name/cl/clamav/package.nix
+++ b/pkgs/by-name/cl/clamav/package.nix
@@ -26,11 +26,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clamav";
-  version = "1.4.4";
+  version = "1.4.6";
 
   src = fetchurl {
     url = "https://www.clamav.net/downloads/production/clamav-${finalAttrs.version}.tar.gz";
-    hash = "sha256-HzwkAa97OIoT/+1+b3K15w8b7XyCw0whg3nQ7kVZVhY=";
+    hash = "sha256-BtvHrfluL2onxUioQc6DyVNg0eEhsQam989W8oKjxhs=";
   };
 
   patches = [
