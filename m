From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shiboken6-generator: 6.12.0 -> 6.12.1
Date: Tue, 01 Dec 2026 12:36:50 +0000
Message-ID: <596091.patch.ddacd988df48@nixpkgs.nixlore.dev>
In-Reply-To: <596091@nixpkgs.nixlore.dev>
References: <596091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596091/commits/ddacd988df48fbf3b0f7fb355b1d0799cb2e67cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shiboken6-generator/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shiboken6-generator/default.nix b/pkgs/development/python-modules/shiboken6-generator/default.nix
index 220e1eee47f0..d5ad4cad52ed 100644
--- a/pkgs/development/python-modules/shiboken6-generator/default.nix
+++ b/pkgs/development/python-modules/shiboken6-generator/default.nix
@@ -13,12 +13,12 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "shiboken6-generator";
-  version = "6.12.0";
+  version = "6.12.1";
 
   src = fetchgit {
     url = "https://code.qt.io/pyside/pyside-setup.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RZUcY1Os6xlFWQ54XJw0BMUGOw8Pe9uevHAqA34PZZQ=";
+    hash = "sha256-XdY89j5HF1IBnQH2Q8zNck2z6xs8H5MpDZog6iDh19E=";
   };
 
   patches = [
