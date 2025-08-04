From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flips: change repo
Date: Mon, 04 Aug 2025 14:20:58 +0000
Message-ID: <430946.patch.150676294e3d@nixpkgs.nixlore.dev>
In-Reply-To: <430946@nixpkgs.nixlore.dev>
References: <430946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430946/commits/150676294e3d21f8607e1b84df64d9a042af2077
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original repo at https://github.com/Alcaro/Flips is archived. More info: https://github.com/flathub/com.github.Alcaro.Flips/issues/5
---
 pkgs/by-name/fl/flips/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flips/package.nix b/pkgs/by-name/fl/flips/package.nix
index f67902b8d945..f677641f8d15 100644
--- a/pkgs/by-name/fl/flips/package.nix
+++ b/pkgs/by-name/fl/flips/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitea,
   libdivsufsort,
   pkg-config,
 
@@ -15,8 +15,9 @@ stdenv.mkDerivation rec {
   pname = "flips";
   version = "198";
 
-  src = fetchFromGitHub {
-    owner = "Alcaro";
+  src = fetchFromGitea {
+    domain = "git.disroot.org";
+    owner = "Sir_Walrus";
     repo = "Flips";
     tag = "v${version}";
     hash = "sha256-zYGDcUbtzstk1sTKgX2Mna0rzH7z6Dic+OvjZLI1umI=";
@@ -48,7 +49,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Patcher for IPS and BPS files";
-    homepage = "https://github.com/Alcaro/Flips";
+    homepage = "https://git.disroot.org/Sir_Walrus/Flips";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ aleksana ];
     platforms = lib.platforms.unix;
