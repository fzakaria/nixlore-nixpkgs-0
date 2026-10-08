From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.pyside6: 6.11.1 -> 6.12.0
Date: Thu, 08 Oct 2026 18:09:49 +0000
Message-ID: <571813.patch.3162d8024757@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/3162d80247571c2d1dd94e5ff1df48664ca966c0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shiboken6-generator/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shiboken6-generator/default.nix b/pkgs/development/python-modules/shiboken6-generator/default.nix
index b1aa8bea4d78..220e1eee47f0 100644
--- a/pkgs/development/python-modules/shiboken6-generator/default.nix
+++ b/pkgs/development/python-modules/shiboken6-generator/default.nix
@@ -13,12 +13,12 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "shiboken6-generator";
-  version = "6.11.1";
+  version = "6.12.0";
 
   src = fetchgit {
     url = "https://code.qt.io/pyside/pyside-setup.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m1vBGIUOgjx+0/MkiCASP6HaX5YM2B/txnbww7dKjCk=";
+    hash = "sha256-RZUcY1Os6xlFWQ54XJw0BMUGOw8Pe9uevHAqA34PZZQ=";
   };
 
   patches = [
