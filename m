From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] extractpdfmark: don't use texlive.combine
Date: Tue, 17 Mar 2026 14:04:02 +0000
Message-ID: <500729.patch.271c68c67040@nixpkgs.nixlore.dev>
In-Reply-To: <500729@nixpkgs.nixlore.dev>
References: <500729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500729/commits/271c68c670407ffa4ea88de91ba9c6064f1cb8ff
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extractpdfmark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/extractpdfmark/package.nix b/pkgs/by-name/ex/extractpdfmark/package.nix
index ffda241e9ef6..4fbf47da5f27 100644
--- a/pkgs/by-name/ex/extractpdfmark/package.nix
+++ b/pkgs/by-name/ex/extractpdfmark/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   poppler,
   stdenv,
-  texlive,
+  texliveMinimal,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     ghostscript
-    texlive.combined.scheme-minimal
+    texliveMinimal
   ];
 
   meta = {
