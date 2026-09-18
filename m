From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librepo: 1.20.0 -> 1.22.1
Date: Fri, 18 Sep 2026 11:48:49 +0000
Message-ID: <564563.patch.8f9377c00206@nixpkgs.nixlore.dev>
In-Reply-To: <564563@nixpkgs.nixlore.dev>
References: <564563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564563/commits/8f9377c002065bd4fa81eb98c26da935b6e5a2ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librepo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librepo/package.nix b/pkgs/by-name/li/librepo/package.nix
index b1f02992cfc2..797e8db87e6e 100644
--- a/pkgs/by-name/li/librepo/package.nix
+++ b/pkgs/by-name/li/librepo/package.nix
@@ -18,7 +18,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.20.0";
+  version = "1.22.1";
   pname = "librepo";
 
   outputs = [
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rpm-software-management";
     repo = "librepo";
     tag = finalAttrs.version;
-    hash = "sha256-KYBHImdGQgf/IZ5FMhzrbBTeZF76AIP3RjVPT3w0oT8=";
+    hash = "sha256-bh0JCLX9ltFJYuAFRaW+yxMOGw2nMtECh98ihE2MseQ=";
   };
 
   nativeBuildInputs = [
