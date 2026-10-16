From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vermouth: 2.4.0 -> 2.6.1
Date: Fri, 16 Oct 2026 10:39:10 +0000
Message-ID: <574793.patch.a540ae20d52d@nixpkgs.nixlore.dev>
In-Reply-To: <574793@nixpkgs.nixlore.dev>
References: <574793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574793/commits/a540ae20d52dc5dc81a9873cc75f43a5b49331e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vermouth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vermouth/package.nix b/pkgs/by-name/ve/vermouth/package.nix
index 90046242e11b..bf9fff6f1af1 100644
--- a/pkgs/by-name/ve/vermouth/package.nix
+++ b/pkgs/by-name/ve/vermouth/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vermouth";
-  version = "2.4.0";
+  version = "2.6.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dekomote";
     repo = "vermouth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fSk3nSpE6Bh/Uvx+tFZX8wX0IbQICy7KvblNYLpmbE4=";
+    hash = "sha256-jQvt4IMpqyM/fxjFT/pm5skgSuHhBShOWTgTXcGC6cs=";
   };
 
   nativeBuildInputs = [
