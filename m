From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfding: 1.14.1 -> 1.15.0
Date: Mon, 02 Nov 2026 16:54:50 +0000
Message-ID: <582311.patch.6aa99bb717d0@nixpkgs.nixlore.dev>
In-Reply-To: <582311@nixpkgs.nixlore.dev>
References: <582311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582311/commits/6aa99bb717d050e09c6d17d714d1be8d1f80dc71
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/mrmn/PdfDing/releases/tag/v1.15.0
Diff: https://codeberg.org/mrmn/PdfDing/compare/v1.14.1...v1.15.0

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/pd/pdfding/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index 0541f84a892a..0263f825f05e 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -12,12 +12,12 @@ let
 in
 python.pkgs.buildPythonPackage (finalAttrs: {
   pname = "pdfding";
-  version = "1.14.1";
+  version = "1.15.0";
   src = fetchFromCodeberg {
     owner = "mrmn";
     repo = "PdfDing";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qy/8gn1dj2+eY445nBCSPD64tJvDIoKzGe33ofOWfu0=";
+    hash = "sha256-7sviMLShkFumWJbwx8soADPl4lteAuE+OJozc4nD9Pw=";
   };
   pyproject = true;
 
