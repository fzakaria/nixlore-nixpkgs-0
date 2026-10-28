From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vermouth: 2.6.1 -> 2.7.0
Date: Wed, 28 Oct 2026 13:13:32 +0000
Message-ID: <580051.patch.ddccb85c8e6c@nixpkgs.nixlore.dev>
In-Reply-To: <580051@nixpkgs.nixlore.dev>
References: <580051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580051/commits/ddccb85c8e6c834ef34356556b02070aeec0e351
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vermouth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vermouth/package.nix b/pkgs/by-name/ve/vermouth/package.nix
index bf9fff6f1af1..3d3cf765b351 100644
--- a/pkgs/by-name/ve/vermouth/package.nix
+++ b/pkgs/by-name/ve/vermouth/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vermouth";
-  version = "2.6.1";
+  version = "2.7.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dekomote";
     repo = "vermouth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jQvt4IMpqyM/fxjFT/pm5skgSuHhBShOWTgTXcGC6cs=";
+    hash = "sha256-lLdTmZCPSFU9GRMABKPXOXuAKO4rkALWF2rPpyMSW2Y=";
   };
 
   nativeBuildInputs = [
