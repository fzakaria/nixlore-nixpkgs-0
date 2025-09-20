From: "cdaringe" <christopher.dieringer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: hash
Date: Sat, 20 Sep 2025 23:32:19 +0000
Message-ID: <444800.patch.01a494aa049f@nixpkgs.nixlore.dev>
In-Reply-To: <444800@nixpkgs.nixlore.dev>
References: <444800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444800/commits/01a494aa049f3acd1df6c9cfcce0e3f1c819e2c7
X-GitHub-Login: cdaringe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/sm64coopdx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/sm64coopdx/package.nix b/pkgs/by-name/sm/sm64coopdx/package.nix
index d633c9b81f97..8e97ed39955a 100644
--- a/pkgs/by-name/sm/sm64coopdx/package.nix
+++ b/pkgs/by-name/sm/sm64coopdx/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "coop-deluxe";
     repo = "sm64coopdx";
     rev = "v1.3.2"; # it seems coopdx has taken on some stylistic versioning...
-    hash = "sha256:37cbb0c7658a3129d14709881e21243348fe225bfba060e8bcdb7222b4b0496a";
+    hash = "sha256-FHH3+pGowkT8asDmU9qxPNDKy4VPKlkA0X7e4gnX9KY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.shelvacu ];
     mainProgram = "sm64coopdx";
     homepage = "https://sm64coopdx.com/";
-    changelog = "https://github.com/coop-deluxe/sm64coopdx/releases/tag/v1.3";
+    changelog = "https://github.com/coop-deluxe/sm64coopdx/releases/tag/v1.3.2";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       # The lua engine, discord sdk, and coopnet library are vendored pre-built. See https://github.com/coop-deluxe/sm64coopdx/tree/v1.0.3/lib
