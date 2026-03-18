From: "Korny666" <asd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mixing-station: improved with version link for latest release
Date: Wed, 18 Mar 2026 20:54:15 +0000
Message-ID: <501143.patch.425964d9d989@nixpkgs.nixlore.dev>
In-Reply-To: <501143@nixpkgs.nixlore.dev>
References: <501143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501143/commits/425964d9d98981961cb47eb320d093088fccb0d4
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixing-station/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
index acc4445ebaaa..e705ba39d310 100644
--- a/pkgs/by-name/mi/mixing-station/package.nix
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.8.0";
 
   src = fetchzip {
-    url = "https://mixingstation.app/backend/api/web/download/update/mixing-station-pc/release";
+    url = "https://mixingstation.app/backend/api/web/download/archive/mixing-station-pc/update/${finalAttrs.version}";
     name = "mixing-station-${finalAttrs.version}.zip";
     extension = "zip";
     hash = "sha256-AGmBCkaYt3kZv/XuR9fkeEVryFw6t/p1CHVirNp+81s=";
@@ -34,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper
-    unzip
   ];
 
   dontBuild = true;
