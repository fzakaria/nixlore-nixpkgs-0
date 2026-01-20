From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] owocr: 1.7.5-unstable-2024-06-26 -> 1.22.8
Date: Tue, 20 Jan 2026 01:07:55 +0000
Message-ID: <481819.patch.bca3cad4ad7b@nixpkgs.nixlore.dev>
In-Reply-To: <481819@nixpkgs.nixlore.dev>
References: <481819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481819/commits/bca3cad4ad7be73935b4d74e39f0eadf1dde8543
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owocr/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ow/owocr/package.nix b/pkgs/by-name/ow/owocr/package.nix
index 8071dccc5e44..8b57199c3ab5 100644
--- a/pkgs/by-name/ow/owocr/package.nix
+++ b/pkgs/by-name/ow/owocr/package.nix
@@ -3,17 +3,16 @@
   python3Packages,
   fetchFromGitHub,
 }:
-
 python3Packages.buildPythonApplication {
   pname = "owocr";
-  version = "1.7.5-unstable-2024-06-26";
+  version = "1.22.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AuroraWright";
     repo = "owocr";
-    rev = "743c64aa16a760f87bf5ea1f54364d828eb3eddb"; # no tags
-    hash = "sha256-TXQwJRgRp7fZBN0r4XGVtlb+iOMRqEUf+LbfBG/vsr8=";
+    rev = "9b9c8b1b4f12a592877a66d727eb25a30462c177"; # no tags
+    hash = "sha256-N9XbuoUbb1qxp/dFacpuDErh01oWmKRdTon3OvLaMfc=";
   };
 
   build-system = [ python3Packages.setuptools ];
@@ -41,6 +40,11 @@ python3Packages.buildPythonApplication {
     manga-ocr
     rapidocr
     requests # winRT OCR
+    python3Packages.pynputfix
+    curl-cffi
+    pygobject3
+    dbus-python
+    pywayland
   ];
 
   doCheck = false; # no tests
