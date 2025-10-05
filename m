From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ndi: test new obs-studio plugin distroav
Date: Sun, 05 Oct 2025 00:00:04 +0000
Message-ID: <448687.patch.465c32121b97@nixpkgs.nixlore.dev>
In-Reply-To: <448687@nixpkgs.nixlore.dev>
References: <448687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448687/commits/465c32121b977ddebd9210a88ce7b8f26188e7ff
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke eval because obs-ndi was removed in #447035.
---
 pkgs/by-name/nd/ndi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nd/ndi/package.nix b/pkgs/by-name/nd/ndi/package.nix
index 316a1583ee89..d04a95769779 100644
--- a/pkgs/by-name/nd/ndi/package.nix
+++ b/pkgs/by-name/nd/ndi/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
   dontStrip = true;
 
   passthru.tests = {
-    inherit (obs-studio-plugins) obs-ndi;
+    inherit (obs-studio-plugins) distroav;
   };
   passthru.updateScript = ./update.py;
 
