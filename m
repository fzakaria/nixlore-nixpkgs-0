From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flycast: 2.5 -> 2.6
Date: Wed, 22 Apr 2026 00:53:04 +0000
Message-ID: <512231.patch.27220ce259ce@nixpkgs.nixlore.dev>
In-Reply-To: <512231@nixpkgs.nixlore.dev>
References: <512231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512231/commits/27220ce259cedcfeacf2f9dcb825bae51179c47c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flycast/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flycast/package.nix b/pkgs/by-name/fl/flycast/package.nix
index 6fa6a6ce8356..c9ab0cfedf83 100644
--- a/pkgs/by-name/fl/flycast/package.nix
+++ b/pkgs/by-name/fl/flycast/package.nix
@@ -13,18 +13,19 @@
   lua,
   miniupnpc,
   SDL2,
+  systemdLibs,
   vulkan-loader,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flycast";
-  version = "2.5";
+  version = "2.6";
 
   src = fetchFromGitHub {
     owner = "flyinghead";
     repo = "flycast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OnlSkwPDUrpj9uEPEAxZO1iSgd5ZiQUJLneu14v9pKQ=";
+    hash = "sha256-Lq6Oj+U4mpwNlL/t3ZB9gjE5NAVQyhdvBwLUGu1C+j0=";
     fetchSubmodules = true;
   };
 
@@ -43,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     lua
     miniupnpc
     SDL2
+    systemdLibs
   ];
 
   cmakeFlags = [
