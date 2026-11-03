From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] xcbuild: use ninjaMinimal
Date: Tue, 03 Nov 2026 16:16:43 +0000
Message-ID: <582736.patch.7c705fd2efe2@nixpkgs.nixlore.dev>
In-Reply-To: <582736@nixpkgs.nixlore.dev>
References: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736/commits/7c705fd2efe2b639a9703c28b1816a905d7c19d1
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcbuild/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index d8e4775e03d0..3ceb397afcd0 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -6,7 +6,7 @@
   libpng,
   libxml2,
   makeBinaryWrapper,
-  ninja,
+  ninjaMinimal,
   stdenv,
   # xcbuild is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv
   stdenv' ? if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv,
@@ -136,7 +136,7 @@ stdenv'.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     makeBinaryWrapper
-    ninja
+    ninjaMinimal
   ];
 
   buildInputs = [
