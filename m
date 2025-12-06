From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-svg2pdfconverter: 1.3.0 -> 2.0.0
Date: Sat, 06 Dec 2025 13:25:10 +0000
Message-ID: <468418.patch.57813d4b53b3@nixpkgs.nixlore.dev>
In-Reply-To: <468418@nixpkgs.nixlore.dev>
References: <468418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468418/commits/57813d4b53b38163a10c45907dd60db3ce7bcf19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-svg2pdfconverter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-svg2pdfconverter/default.nix b/pkgs/development/python-modules/sphinxcontrib-svg2pdfconverter/default.nix
index 11a12dfdb2f3..1b9b31024ef1 100644
--- a/pkgs/development/python-modules/sphinxcontrib-svg2pdfconverter/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-svg2pdfconverter/default.nix
@@ -17,13 +17,13 @@ assert (withCairosvg || withInkscape || withLibrsvg);
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-svg2pdfconverter";
-  version = "1.3.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "sphinxcontrib_svg2pdfconverter";
-    hash = "sha256-ZBGkzC9X7tlqDXu/oTn2jL55gwGIgeHm18RgU81pkR8=";
+    hash = "sha256-q5yPEIA5HiMYEtIKvyZXpp7jVXRWOxAUQU+VOWSpX6M=";
   };
 
   # for enabled modules: provide the full path to the binary
