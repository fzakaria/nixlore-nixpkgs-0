From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] flips: change repo
Date: Fri, 01 Aug 2025 20:22:55 +0000
Message-ID: <430209.patch.a3f4dd9aef41@nixpkgs.nixlore.dev>
In-Reply-To: <430209@nixpkgs.nixlore.dev>
References: <430209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430209/commits/a3f4dd9aef41e450e4acdf83e7243c33df3de5b6
X-GitHub-Login: fm7-1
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
