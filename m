From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] imv: move cmocka to checkInputs
Date: Fri, 28 Nov 2025 04:59:54 +0000
Message-ID: <465831.patch.2ca5afd2a962@nixpkgs.nixlore.dev>
In-Reply-To: <465831@nixpkgs.nixlore.dev>
References: <465831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465831/commits/2ca5afd2a9625384c6bda49f05e55abd30519218
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit b732e7fbbb062f6b68df6a7c8649cd9516275077)
---
 pkgs/by-name/im/imv/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index 12e3ee72f1a6..a371fc7b3e46 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -119,7 +119,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    cmocka
     libGL
     icu
     libxkbcommon
@@ -133,6 +132,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     tinyxxd
   ];
+  checkInputs = [
+    cmocka
+  ];
 
   meta = {
     description = "Command line image viewer for tiling window managers";
