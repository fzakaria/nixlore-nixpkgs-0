From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libretranslate: 1.9.6 -> 1.10.0
Date: Tue, 24 Nov 2026 12:49:40 +0000
Message-ID: <592555.patch.c1b9e92d46b2@nixpkgs.nixlore.dev>
In-Reply-To: <592555@nixpkgs.nixlore.dev>
References: <592555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592555/commits/c1b9e92d46b21100db298dc48f305bf7de60899d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libretranslate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
index b3ababe0bd61..7e8f9af5e80a 100644
--- a/pkgs/development/python-modules/libretranslate/default.nix
+++ b/pkgs/development/python-modules/libretranslate/default.nix
@@ -39,14 +39,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "libretranslate";
-  version = "1.9.6";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LibreTranslate";
     repo = "LibreTranslate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AIjbwx2WoynN/ExGNQ2fhHxjEM/2LIvgydaA7ylU0D8=";
+    hash = "sha256-ZW1nzMb3jCS/XZu4ik93sUglNsJuwKde+RIiQSvnZh8=";
   };
 
   build-system = [
