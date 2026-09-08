From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpkg: 1.23.7 -> 1.23.12
Date: Tue, 08 Sep 2026 13:19:19 +0000
Message-ID: <561260.patch.0d2ec75ed452@nixpkgs.nixlore.dev>
In-Reply-To: <561260@nixpkgs.nixlore.dev>
References: <561260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561260/commits/0d2ec75ed452b593d8bf0aad5430dd6bd77064cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpkg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dp/dpkg/package.nix b/pkgs/by-name/dp/dpkg/package.nix
index 6d370bbb7f06..c48f54c435f0 100644
--- a/pkgs/by-name/dp/dpkg/package.nix
+++ b/pkgs/by-name/dp/dpkg/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dpkg";
-  version = "1.23.7";
+  version = "1.23.12";
 
   src = fetchgit {
     url = "https://git.launchpad.net/ubuntu/+source/dpkg";
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       rm -rf .git
       popd
     '';
-    hash = "sha256-8Joo/pcizlbtuuiUL8ev6/00ru+lh8/hzEPsO7fm2R0=";
+    hash = "sha256-O/6uggci8VK4LEL472LuExrMIJ8UW7IRpfRl3M/2tDI=";
   };
 
   configureFlags = [
