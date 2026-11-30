From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-client: 35.0.3 -> 35.0.4
Date: Mon, 30 Nov 2026 03:06:45 +0000
Message-ID: <595339.patch.54851f94b850@nixpkgs.nixlore.dev>
In-Reply-To: <595339@nixpkgs.nixlore.dev>
References: <595339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595339/commits/54851f94b850a264fb670f7d93d64c4c00a174d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index 454f501d2b29..61a531d19d00 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextcloud-client";
-  version = "35.0.3";
+  version = "35.0.4";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nextcloud-releases";
     repo = "desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yvgy8As5V+OeBed9wIOPGb0gkl7VezHK4HqoJ/PK0T8=";
+    hash = "sha256-AhnFN2I/fJES84X1++U7D5uQQho/81AaxDmIoeogz40=";
   };
 
   __structuredAttrs = true;
