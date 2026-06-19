From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] cdemu-client: 3.3.0 -> 3.3.1
Date: Fri, 19 Jun 2026 01:09:22 +0000
Message-ID: <533156.patch.de016f14aaaf@nixpkgs.nixlore.dev>
In-Reply-To: <533156@nixpkgs.nixlore.dev>
References: <533156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533156/commits/de016f14aaaf84b056d65eb56ce1fdc562ef0def
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a93061ccc7789ec3fcf3866eec9ef01bbd211dc3)
---
 pkgs/by-name/cd/cdemu-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cd/cdemu-client/package.nix b/pkgs/by-name/cd/cdemu-client/package.nix
index 9e409d46fb4c..f5915f76ef43 100644
--- a/pkgs/by-name/cd/cdemu-client/package.nix
+++ b/pkgs/by-name/cd/cdemu-client/package.nix
@@ -11,11 +11,11 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cdemu-client";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/cdemu/cdemu-client-${finalAttrs.version}.tar.xz";
-    hash = "sha256-WiKm00ZKUDeHX6RII4+JKruAzUyWzZWyI0iZeDqksnA=";
+    hash = "sha256-26KMd2NtoMHG2AJgPGSJTgcshfSyJzW0dUipmA3NGlw=";
   };
 
   nativeBuildInputs = [
