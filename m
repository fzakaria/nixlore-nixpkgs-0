From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] xreader: 4.6.10 -> 4.6.11
Date: Sun, 22 Nov 2026 15:05:42 +0000
Message-ID: <591760.patch.01b5c0895902@nixpkgs.nixlore.dev>
In-Reply-To: <591760@nixpkgs.nixlore.dev>
References: <591760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591760/commits/01b5c08959022dd48803fc3d25513020a674dacb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xreader/compare/4.6.10...4.6.11
---
 pkgs/by-name/xr/xreader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xreader/package.nix b/pkgs/by-name/xr/xreader/package.nix
index 04d9aacc2828..7fcbcd8a4a36 100644
--- a/pkgs/by-name/xr/xreader/package.nix
+++ b/pkgs/by-name/xr/xreader/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xreader";
-  version = "4.6.10";
+  version = "4.6.11";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xreader";
     rev = finalAttrs.version;
-    hash = "sha256-11dVFMPsz97JLseRKigsCBcPAvLSq9qDaTur0o66c2g=";
+    hash = "sha256-2MgSz8dS6TFyjf7eFJQyxz/+sxeZA3spKvaE6disFUo=";
   };
 
   nativeBuildInputs = [
