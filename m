From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgedit-gfls: 0.5.0 -> 0.5.1
Date: Fri, 27 Nov 2026 10:24:44 +0000
Message-ID: <594051.patch.04329fe1de5c@nixpkgs.nixlore.dev>
In-Reply-To: <594051@nixpkgs.nixlore.dev>
References: <594051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594051/commits/04329fe1de5c0bdbcb8b83804e295d12772ed291
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgedit-gfls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgedit-gfls/package.nix b/pkgs/by-name/li/libgedit-gfls/package.nix
index 137c87642972..dd630c7352b7 100644
--- a/pkgs/by-name/li/libgedit-gfls/package.nix
+++ b/pkgs/by-name/li/libgedit-gfls/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgedit-gfls";
-  version = "0.5.0";
+  version = "0.5.1";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "libgedit-gfls";
     tag = finalAttrs.version;
     forceFetchGit = true; # To avoid occasional 501 failures.
-    hash = "sha256-48QO//vdF26hVkwdpw7ld+l5p/ZnrG71WOw/CCxDptg=";
+    hash = "sha256-VMtBF+8Snu2B/pmffT31dwb/M5oDkUGl16y8o4kXhJ8=";
   };
 
   nativeBuildInputs = [
