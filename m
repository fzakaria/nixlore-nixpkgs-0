From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redumper: 770 -> 772
Date: Sat, 07 Nov 2026 20:09:04 +0000
Message-ID: <584670.patch.82fb5d18d80a@nixpkgs.nixlore.dev>
In-Reply-To: <584670@nixpkgs.nixlore.dev>
References: <584670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584670/commits/82fb5d18d80a04f58d7c970021f95c9437a2c101
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/superg/redumper/compare/b770...b772

Changelog: https://github.com/superg/redumper/releases/tag/b772
---
 pkgs/by-name/re/redumper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index fdb88d385b7f..ffa7ec39a242 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -12,7 +12,7 @@
 
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
-  version = "770";
+  version = "772";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "superg";
     repo = "redumper";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-TW2Pf1w2nzgc8r/k+jT8AbmxLK0b+a9MBFV0oGi00XA=";
+    hash = "sha256-CTxJ/ANhxDQeCMys/xTzv3VvW+Y7D72LLXEdMvEQojU=";
   };
 
   patches = [
