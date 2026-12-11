From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jogger: 1.2.5 -> 2.3.0
Date: Fri, 11 Dec 2026 04:25:25 +0000
Message-ID: <600621.patch.01e2c48a4ffa@nixpkgs.nixlore.dev>
In-Reply-To: <600621@nixpkgs.nixlore.dev>
References: <600621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600621/commits/01e2c48a4ffacf8d5e8b7c6b81f74da67594fd5c
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jogger/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/jogger/package.nix b/pkgs/by-name/jo/jogger/package.nix
index dd938e52d4ad..6ed95dcda440 100644
--- a/pkgs/by-name/jo/jogger/package.nix
+++ b/pkgs/by-name/jo/jogger/package.nix
@@ -17,22 +17,23 @@
   espeak,
   sqlite,
   glib-networking,
+  libsoup_3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jogger";
-  version = "1.2.5";
+  version = "2.3.0";
 
   src = fetchFromCodeberg {
     owner = "baarkerlounger";
     repo = "jogger";
     tag = finalAttrs.version;
-    hash = "sha256-bju9XXMT6HRHG9QViO+FQCYQ+llrC+GP/AlIha0mxkM=";
+    hash = "sha256-Fos37S+DvefTxIWxcfQgUqPtgB+YFbpMoNtBXSfojPM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-k4nUtFdwCWa8flSkOEQe7UqorpYPCGrcXHTvVOqoAQI=";
+    hash = "sha256-5QUCPGdmFICBd5h8GRaCllkJ8XlpcvJOi4kskthfiC4=";
   };
 
   nativeBuildInputs = [
@@ -55,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     espeak
     sqlite
     glib-networking
+    libsoup_3
   ];
 
   meta = {
