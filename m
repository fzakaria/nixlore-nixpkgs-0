From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxquota: 4.10 -> 4.11
Date: Fri, 12 Dec 2025 00:38:53 +0000
Message-ID: <470021.patch.25c00305e68a@nixpkgs.nixlore.dev>
In-Reply-To: <470021@nixpkgs.nixlore.dev>
References: <470021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470021/commits/25c00305e68a9df06e877c23129889ce74718209
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linuxquota/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linuxquota/package.nix b/pkgs/by-name/li/linuxquota/package.nix
index e944bb0311a5..5154aa27b82d 100644
--- a/pkgs/by-name/li/linuxquota/package.nix
+++ b/pkgs/by-name/li/linuxquota/package.nix
@@ -10,12 +10,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "4.10";
+  version = "4.11";
   pname = "quota";
 
   src = fetchurl {
     url = "mirror://sourceforge/linuxquota/quota-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-oEoMr8opwVvotqxmDgYYi8y4AsGe/i58Ge1/PWZ+z14=";
+    hash = "sha256-ClG4+SAlTY6Dw0pMMIK30kH11v1lGIr63ymFnVIj73g=";
   };
 
   outputs = [
