From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccrypt: split man output
Date: Sun, 08 Feb 2026 12:31:01 +0000
Message-ID: <488316.patch.9a43b5224469@nixpkgs.nixlore.dev>
In-Reply-To: <488316@nixpkgs.nixlore.dev>
References: <488316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488316/commits/9a43b5224469975af64c9f91f9ed615ed645d4b4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccrypt/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cc/ccrypt/package.nix b/pkgs/by-name/cc/ccrypt/package.nix
index d64e62913e3f..6fe179cfef91 100644
--- a/pkgs/by-name/cc/ccrypt/package.nix
+++ b/pkgs/by-name/cc/ccrypt/package.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "format" ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = {
     homepage = "https://ccrypt.sourceforge.net/";
     description = "Utility for encrypting and decrypting files and streams with AES-256";
