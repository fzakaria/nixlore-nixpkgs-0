From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scite: 5.6.5 -> 5.7.0
Date: Sat, 22 Aug 2026 03:29:53 +0000
Message-ID: <555281.patch.e0c3ed38a41d@nixpkgs.nixlore.dev>
In-Reply-To: <555281@nixpkgs.nixlore.dev>
References: <555281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555281/commits/e0c3ed38a41d1b52521a999004f07265a494d1e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scite/package.nix b/pkgs/by-name/sc/scite/package.nix
index 84875f4e42d9..886c12fb7119 100644
--- a/pkgs/by-name/sc/scite/package.nix
+++ b/pkgs/by-name/sc/scite/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scite";
-  version = "5.6.5";
+  version = "5.7.0";
 
   src = fetchurl {
     url = "https://www.scintilla.org/scite${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.tgz";
-    hash = "sha256-HXkBz7v+oRfBNTqBhLgXFCMwblk6Mltp6OoR8X5kBL0=";
+    hash = "sha256-72smPCYpEvj9WMyj1bmv/l7UXHNiWoDRLIqpNHV60k8=";
   };
 
   nativeBuildInputs = [
