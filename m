From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zita-resampler: use fetchzip
Date: Tue, 16 Dec 2025 00:27:15 +0000
Message-ID: <471202.patch.0ed6650f65fd@nixpkgs.nixlore.dev>
In-Reply-To: <471202@nixpkgs.nixlore.dev>
References: <471202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471202/commits/0ed6650f65fdc86d8f949eb375e0c41663d72fa8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 442a10cf7a09e31926d122d15f2f8855fa089045)
---
 pkgs/by-name/zi/zita-resampler/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zita-resampler/package.nix b/pkgs/by-name/zi/zita-resampler/package.nix
index 8846955ab9fe..52fd8060514d 100644
--- a/pkgs/by-name/zi/zita-resampler/package.nix
+++ b/pkgs/by-name/zi/zita-resampler/package.nix
@@ -1,16 +1,16 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchzip,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zita-resampler";
   version = "1.11.2";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/zita-resampler-${finalAttrs.version}.tar.xz";
-    hash = "sha256-qlxU5pYGmvJvPx/tSpYxE8wSN83f1XrlhCq8sazVSSw=";
+    hash = "sha256-0lgpTOxf8y32GgYtcVbLDUDzyKvbsSZx3LKaDcdID6A=";
   };
 
   makeFlags = [
