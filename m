From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-client: 35.0.0 -> 35.0.3
Date: Mon, 26 Oct 2026 04:57:08 +0000
Message-ID: <579085.patch.15fd9dfbc9e7@nixpkgs.nixlore.dev>
In-Reply-To: <579085@nixpkgs.nixlore.dev>
References: <579085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579085/commits/15fd9dfbc9e7c211bce84f518a030b8cff537acd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index 9ffd4c020e48..454f501d2b29 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextcloud-client";
-  version = "35.0.0";
+  version = "35.0.3";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nextcloud-releases";
     repo = "desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DtdQ0PbICVYSBbUMGI/iYMjJym44E1yCAiD68oo+Cwc=";
+    hash = "sha256-yvgy8As5V+OeBed9wIOPGb0gkl7VezHK4HqoJ/PK0T8=";
   };
 
   __structuredAttrs = true;
