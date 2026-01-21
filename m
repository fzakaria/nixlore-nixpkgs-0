From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libivykiss: add man & dev outputs
Date: Wed, 21 Jan 2026 11:51:34 +0000
Message-ID: <482261.patch.8e5edc1f7505@nixpkgs.nixlore.dev>
In-Reply-To: <482261@nixpkgs.nixlore.dev>
References: <482261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482261/commits/8e5edc1f750532ce15f1fb0e4db0194b7fb00d82
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libivykis/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libivykis/package.nix b/pkgs/by-name/li/libivykis/package.nix
index ecb9a03dca77..e6232dd1daed 100644
--- a/pkgs/by-name/li/libivykis/package.nix
+++ b/pkgs/by-name/li/libivykis/package.nix
@@ -27,6 +27,12 @@ stdenv.mkDerivation rec {
     protobufc
   ];
 
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
   meta = {
     homepage = "https://libivykis.sourceforge.net/";
     description = ''
