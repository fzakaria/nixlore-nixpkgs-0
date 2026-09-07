From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwacom-surface: 2.19.1 -> 2.20.0
Date: Mon, 07 Sep 2026 12:18:26 +0000
Message-ID: <560873.patch.c25b1e4b1a62@nixpkgs.nixlore.dev>
In-Reply-To: <560873@nixpkgs.nixlore.dev>
References: <560873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560873/commits/c25b1e4b1a6205215a714e10d7ebce4ae05e03f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwacom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
index bcbd92554548..3894cbb6256c 100644
--- a/pkgs/by-name/li/libwacom/package.nix
+++ b/pkgs/by-name/li/libwacom/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libwacom";
-  version = "2.19.1";
+  version = "2.20.0";
 
   outputs = [
     "bin"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linuxwacom";
     repo = "libwacom";
     rev = "libwacom-${finalAttrs.version}";
-    hash = "sha256-BYfMltOBhb9iS2sTazibcdIaAq5WHecHJIHIfu/cUAQ=";
+    hash = "sha256-avMZsTNxBp2slpbpJ0VmcS6nKUKfnWMcTqrcFdVgZmA=";
   };
 
   postPatch = ''
