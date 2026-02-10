From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groonga: 15.2.3 -> 16.0.9
Date: Tue, 10 Feb 2026 06:28:03 +0000
Message-ID: <488968.patch.bb7984841871@nixpkgs.nixlore.dev>
In-Reply-To: <488968@nixpkgs.nixlore.dev>
References: <488968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488968/commits/bb79848418713a245f5cb1877901cc8d892f0c67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groonga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/groonga/package.nix b/pkgs/by-name/gr/groonga/package.nix
index 2c995d07f11f..16bcfe594ef4 100644
--- a/pkgs/by-name/gr/groonga/package.nix
+++ b/pkgs/by-name/gr/groonga/package.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "groonga";
-  version = "15.2.3";
+  version = "16.0.9";
 
   src = fetchurl {
     url = "https://packages.groonga.org/source/groonga/groonga-${finalAttrs.version}.tar.gz";
-    hash = "sha256-DwLNXhq/adrajX2HX0Cpr6UBT8yMDWRfa/sYDnGOpnI=";
+    hash = "sha256-SqDLwAYcxoX8yTNVxCqCUucYjY8G/6VZwST4j1LrxUY=";
   };
 
   patches = [
