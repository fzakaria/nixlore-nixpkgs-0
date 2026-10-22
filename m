From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libgedit-gfls: 0.4.2 -> 0.5.0
Date: Thu, 22 Oct 2026 18:18:14 +0000
Message-ID: <577486.patch.18d31a9f8d32@nixpkgs.nixlore.dev>
In-Reply-To: <577486@nixpkgs.nixlore.dev>
References: <577486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577486/commits/18d31a9f8d329e56f28311581f161d57a87cbd62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gedit/libgedit-gfls/-/compare/0.4.0...0.5.0
---
 pkgs/by-name/li/libgedit-gfls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgedit-gfls/package.nix b/pkgs/by-name/li/libgedit-gfls/package.nix
index 554b7bf8dcba..137c87642972 100644
--- a/pkgs/by-name/li/libgedit-gfls/package.nix
+++ b/pkgs/by-name/li/libgedit-gfls/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgedit-gfls";
-  version = "0.4.2";
+  version = "0.5.0";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "libgedit-gfls";
     tag = finalAttrs.version;
     forceFetchGit = true; # To avoid occasional 501 failures.
-    hash = "sha256-8nr8rBvSBLadhxHipZiWOJj663R9jP6kFurSKp3n0U0=";
+    hash = "sha256-48QO//vdF26hVkwdpw7ld+l5p/ZnrG71WOw/CCxDptg=";
   };
 
   nativeBuildInputs = [
