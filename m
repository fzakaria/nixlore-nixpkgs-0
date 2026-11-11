From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xcpc: 0.52.1 -> 0.53.0
Date: Wed, 11 Nov 2026 14:49:11 +0000
Message-ID: <586758.patch.6218afd7cb3f@nixpkgs.nixlore.dev>
In-Reply-To: <586758@nixpkgs.nixlore.dev>
References: <586758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586758/commits/6218afd7cb3fa4bbe6adbee4c4bf47796c35bb19
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ponceto/xcpc-emulator/releases/tag/xcpc-0.53.0

The previous release does not build with glibc newer than 2.42.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/xc/xcpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xcpc/package.nix b/pkgs/by-name/xc/xcpc/package.nix
index 67293854b9e1..c0708872f15c 100644
--- a/pkgs/by-name/xc/xcpc/package.nix
+++ b/pkgs/by-name/xc/xcpc/package.nix
@@ -11,14 +11,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.52.1";
+  version = "0.53.0";
   pname = "xcpc";
 
   src = fetchFromGitHub {
     owner = "ponceto";
     repo = "xcpc-emulator";
     rev = "xcpc-${finalAttrs.version}";
-    hash = "sha256-N4UfnCbebaAhx0490niMov/JqlrXt5goblWbW0ajkcc=";
+    hash = "sha256-v4ReecpOynlGFNax+Z0Vng5wqvT92fdPr2fSZfbDeRU=";
   };
 
   nativeBuildInputs = [
