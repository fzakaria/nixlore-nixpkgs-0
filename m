From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shaderc: 2026.1 -> 2026.5
Date: Tue, 28 Apr 2026 00:32:55 +0000
Message-ID: <514263.patch.6006e93c62eb@nixpkgs.nixlore.dev>
In-Reply-To: <514263@nixpkgs.nixlore.dev>
References: <514263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514263/commits/6006e93c62ebe13856a652977562ad6148047af8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shaderc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shaderc/package.nix b/pkgs/by-name/sh/shaderc/package.nix
index 63fcc8f11e88..c1d1482b7a1d 100644
--- a/pkgs/by-name/sh/shaderc/package.nix
+++ b/pkgs/by-name/sh/shaderc/package.nix
@@ -14,7 +14,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "shaderc";
-  version = "2026.1";
+  version = "2026.5";
 
   outputs = [
     "out"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google";
     repo = "shaderc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-OiBv18zxeE/gqY4zOMXTsCdkAEWo9BIehdu/adw0+cE=";
+    hash = "sha256-GlBJxI6fRTlxG8AlE86XfFQw7eQf4wtMdv4vpxZxMNA=";
   };
 
   patches = [
