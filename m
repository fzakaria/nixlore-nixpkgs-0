From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miru: 0.11.0 -> 0.12.0
Date: Tue, 13 Oct 2026 11:41:43 +0000
Message-ID: <573572.patch.5e7e3c07176b@nixpkgs.nixlore.dev>
In-Reply-To: <573572@nixpkgs.nixlore.dev>
References: <573572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573572/commits/5e7e3c07176b869cd4c093d2d0de01c57dd600c4
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miru/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
index 6cd51900611e..eb46b4ca2501 100644
--- a/pkgs/by-name/mi/miru/package.nix
+++ b/pkgs/by-name/mi/miru/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miru";
-  version = "0.11.0";
+  version = "0.12.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Vaishnav-Sabari-Girish";
     repo = "miru";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iCOOejuECykncjd6RCrJ4wpsaJKUg0RgFiBEQbprsiA=";
+    hash = "sha256-7bljx2sUXD/Bkj5Ubtf8P5HDpDxnrZvBB8arE2ol0AY=";
   };
 
   nativeBuildInputs = [
