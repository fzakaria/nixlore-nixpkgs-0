From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.conda: 26.5.2 -> 26.7.2
Date: Sun, 21 Jun 2026 07:18:52 +0000
Message-ID: <533842.patch.be8fc6a78dc0@nixpkgs.nixlore.dev>
In-Reply-To: <533842@nixpkgs.nixlore.dev>
References: <533842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533842/commits/be8fc6a78dc0873598131c2bf5efbf5206fb813f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/conda/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/conda/default.nix b/pkgs/development/python-modules/conda/default.nix
index 8264c4fe5d84..6cac73641e08 100644
--- a/pkgs/development/python-modules/conda/default.nix
+++ b/pkgs/development/python-modules/conda/default.nix
@@ -28,7 +28,7 @@
 buildPythonPackage rec {
   __structuredAttrs = true;
   pname = "conda";
-  version = "26.5.2";
+  version = "26.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "conda";
     repo = "conda";
     tag = version;
-    hash = "sha256-hiH25EcybtyEuks496VgiP4TPwNKI3x1URfwuefJRls=";
+    hash = "sha256-+M9AM5yYlWMdPSVNr4bTioX41Ni+JpF6m2vhxVyLx2Q=";
   };
 
   build-system = [
