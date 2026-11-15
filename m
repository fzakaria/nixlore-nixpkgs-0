From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] padthv1: 1.5.1 -> 1.5.2
Date: Sun, 15 Nov 2026 01:27:21 +0000
Message-ID: <588421.patch.94cffa7af491@nixpkgs.nixlore.dev>
In-Reply-To: <588421@nixpkgs.nixlore.dev>
References: <588421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588421/commits/94cffa7af491209b05f247e4937b8d7c3914d95b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/padthv1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/padthv1/package.nix b/pkgs/by-name/pa/padthv1/package.nix
index 73cdc8cbdedb..7af82f6d0524 100644
--- a/pkgs/by-name/pa/padthv1/package.nix
+++ b/pkgs/by-name/pa/padthv1/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "padthv1";
-  version = "1.5.1";
+  version = "1.5.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/padthv1/padthv1-${finalAttrs.version}.tar.gz";
-    hash = "sha256-pvm5rY43oQD0gdT64jXM3XXXCDZ0OTNqM9q2XWW1paU=";
+    hash = "sha256-9c6w9UKHi0vo4PEvKlwakxisEfwCP+cYNht5/brymLA=";
   };
 
   nativeBuildInputs = [
