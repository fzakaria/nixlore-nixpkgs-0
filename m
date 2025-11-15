From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xjadeo: 0.8.14-unstable-2025-09-30 -> 0.8.15
Date: Sat, 15 Nov 2025 03:47:30 +0000
Message-ID: <461807.patch.8ae400cf466e@nixpkgs.nixlore.dev>
In-Reply-To: <461807@nixpkgs.nixlore.dev>
References: <461807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461807/commits/8ae400cf466e0b2af0173f899fb59cc48e725058
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xj/xjadeo/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xj/xjadeo/package.nix b/pkgs/by-name/xj/xjadeo/package.nix
index 935e1ea1bd51..2e6205de3867 100644
--- a/pkgs/by-name/xj/xjadeo/package.nix
+++ b/pkgs/by-name/xj/xjadeo/package.nix
@@ -15,15 +15,15 @@
   xorg,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xjadeo";
-  version = "0.8.14-unstable-2025-09-30";
+  version = "0.8.15";
 
   src = fetchFromGitHub {
     owner = "x42";
     repo = "xjadeo";
-    rev = "88dbd570148f05956ce9dcc49d4957250d516c7c";
-    hash = "sha256-SFP1uYaPEN9eqB4xaN6V17OGQrOF4ZyBM8NiZ+tSuYY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/8CxOPDbtr82XuJwBH+Yta6SJB7bsujOPBGwbxrmjZc=";
   };
 
   nativeBuildInputs = [
@@ -62,4 +62,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ mitchmindtree ];
   };
-}
+})
