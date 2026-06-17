From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clamav: 1.4.3 -> 1.4.4
Date: Wed, 17 Jun 2026 11:27:01 +0000
Message-ID: <532630.patch.6a42571bf529@nixpkgs.nixlore.dev>
In-Reply-To: <532630@nixpkgs.nixlore.dev>
References: <532630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532630/commits/6a42571bf52984698e6a69446bee3d0cbf79c65e
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/Cisco-Talos/clamav/releases/tag/clamav-1.4.4

diff: https://github.com/Cisco-Talos/clamav/compare/clamav-1.4.3...clamav-1.4.4
---
 pkgs/by-name/cl/clamav/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clamav/package.nix b/pkgs/by-name/cl/clamav/package.nix
index 155046aa8e16..0e95015b615f 100644
--- a/pkgs/by-name/cl/clamav/package.nix
+++ b/pkgs/by-name/cl/clamav/package.nix
@@ -26,11 +26,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clamav";
-  version = "1.4.3";
+  version = "1.4.4";
 
   src = fetchurl {
     url = "https://www.clamav.net/downloads/production/clamav-${finalAttrs.version}.tar.gz";
-    hash = "sha256-2HTKvz1HZbNbUY71NWWKHm7HSAIAah1hP58SSqE0MhA=";
+    hash = "sha256-HzwkAa97OIoT/+1+b3K15w8b7XyCw0whg3nQ7kVZVhY=";
   };
 
   patches = [
