From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.levenshtein: 0.27.5 -> 0.27.6
Date: Mon, 07 Dec 2026 14:39:38 +0000
Message-ID: <598785.patch.3110504b49ad@nixpkgs.nixlore.dev>
In-Reply-To: <598785@nixpkgs.nixlore.dev>
References: <598785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598785/commits/3110504b49adeaf7147fb24e4de24dce20c4b4b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/levenshtein/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
index 82105bb36fd3..c4cab75ef64c 100644
--- a/pkgs/development/python-modules/levenshtein/default.nix
+++ b/pkgs/development/python-modules/levenshtein/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAtts: {
   pname = "levenshtein";
-  version = "0.27.5";
+  version = "0.27.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "Levenshtein";
     tag = "v${finalAtts.version}";
-    hash = "sha256-W21aC2/dJ7IoK9SnGSqXsJx9/1lF4ymnPGOdMU+T7O4=";
+    hash = "sha256-2bfoIs0ar3yzZ+m6uSRq0jg4VsOd+hxXuRARNO2/jTg=";
   };
 
   build-system = [
