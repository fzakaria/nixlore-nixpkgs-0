From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmediainfo: 26.05 -> 26.10
Date: Tue, 06 Oct 2026 12:56:13 +0000
Message-ID: <570870.patch.00b80b594641@nixpkgs.nixlore.dev>
In-Reply-To: <570870@nixpkgs.nixlore.dev>
References: <570870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570870/commits/00b80b594641e031c75e2ec847c4d72ae7fbc493
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmediainfo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmediainfo/package.nix b/pkgs/by-name/li/libmediainfo/package.nix
index 5597609ebe35..d563cb7ab009 100644
--- a/pkgs/by-name/li/libmediainfo/package.nix
+++ b/pkgs/by-name/li/libmediainfo/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmediainfo";
-  version = "26.05";
+  version = "26.10";
 
   src = fetchurl {
     url = "https://mediaarea.net/download/source/libmediainfo/${finalAttrs.version}/libmediainfo_${finalAttrs.version}.tar.xz";
-    hash = "sha256-wIsth7L7XttFJsKooxfrHyz/RIB+RjGgN8qfmh1FUFQ=";
+    hash = "sha256-qAb9NlklSaA+gQSG9BWmhY1NjxQGa/vpezKkR81etZA=";
   };
 
   nativeBuildInputs = [
