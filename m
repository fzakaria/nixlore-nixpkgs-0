From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cf: 1.0.0-beta.27 -> 1.0.0-beta.28
Date: Sun, 08 Nov 2026 03:18:32 +0000
Message-ID: <584816.patch.bf8349aaa437@nixpkgs.nixlore.dev>
In-Reply-To: <584816@nixpkgs.nixlore.dev>
References: <584816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584816/commits/bf8349aaa4373a6d4b1fc0392e3d219d2e587eca
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cloudflare/cf/blob/cf@1.0.0-beta.28/packages/cli/CHANGELOG.md
---
 pkgs/by-name/cf/cf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
index eabf0b90dc4c..7ebff2d64815 100644
--- a/pkgs/by-name/cf/cf/package.nix
+++ b/pkgs/by-name/cf/cf/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cf";
-  version = "1.0.0-beta.27";
+  version = "1.0.0-beta.28";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cloudflare";
     repo = "cf";
     tag = "cf@${finalAttrs.version}";
-    hash = "sha256-gFJ7kE7SPH7p4dx2939GBq8dlB9xhaJjLZmsmyy2Tgs=";
+    hash = "sha256-p0GBsdsuV/1tQhcNL0ysi+g4lRr3NvUlM8UpWVsnI1E=";
   };
 
   pnpmWorkspaces = [ "cf" ];
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     fetcherVersion = 4;
     # Avoid pnpm's macOS clone probe leaving v11/links in the dependency archive.
     pnpmInstallFlags = [ "--package-import-method=copy" ];
-    hash = "sha256-NoNkfM9K7S4CaizUtEUh6bpgwkWIFfIMaG4gC5RqFYM=";
+    hash = "sha256-cpi//8CVaU9KHJHetNKk0xW+YW6Lfo/d/KQZeGKX/Rs=";
   };
 
   nativeBuildInputs = [
