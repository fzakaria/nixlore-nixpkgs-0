From: "Rychagov Danila" <rychagovda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] waterfox: 6.5.4 -> 6.6.3
Date: Thu, 02 Oct 2025 23:43:35 +0000
Message-ID: <448095.patch.b66907c9c844@nixpkgs.nixlore.dev>
In-Reply-To: <448095@nixpkgs.nixlore.dev>
References: <448095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448095/commits/b66907c9c8449bc4722132a6b563c7f8b1b68cc3
X-GitHub-Login: cmdorexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waterfox/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
index f7677d5bf944..ed81a832cc0b 100644
--- a/pkgs/by-name/wa/waterfox/package.nix
+++ b/pkgs/by-name/wa/waterfox/package.nix
@@ -45,7 +45,7 @@
 }:
 
 let
-  version = "6.5.4";
+  version = "6.6.3";
 
   desktopItem = makeDesktopItem {
     name = "waterfox";
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://cdn1.waterfox.net/waterfox/releases/${finalAttrs.version}/Linux_x86_64/waterfox-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-1zoUMVGZqI2RtCttf43W1CeWLYoQ0jxnF6x0n0IpLQ0=";
+    hash = "sha256-dYjQ7ebR72sTfjfFEvrga4WFjbDlv6E9L1tYuqvGROo=";
   };
 
   nativeBuildInputs = [
@@ -204,6 +204,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [
       joyfulcat
+      cmdorexe
     ];
   };
 })
