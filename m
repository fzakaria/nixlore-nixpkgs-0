From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stirling-pdf.services.default: use unoserver
Date: Sun, 22 Mar 2026 13:53:28 +0000
Message-ID: <502210.patch.602b7e820e3a@nixpkgs.nixlore.dev>
In-Reply-To: <502210@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210/commits/602b7e820e3a457abbe11a3ad83c4598868c81a4
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/st/stirling-pdf/service.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stirling-pdf/service.nix b/pkgs/by-name/st/stirling-pdf/service.nix
index ef03d9e9b075..f495fc960ba6 100644
--- a/pkgs/by-name/st/stirling-pdf/service.nix
+++ b/pkgs/by-name/st/stirling-pdf/service.nix
@@ -6,7 +6,7 @@
   qpdf,
   ocrmypdf,
   poppler-utils,
-  unoconv,
+  unoserver,
   pngquant,
   tesseract,
   python3,
@@ -101,7 +101,7 @@ in
               qpdf
               ocrmypdf
               poppler-utils
-              unoconv # TODO package and move to unoserver https://github.com/NixOS/nixpkgs/pull/380655#issuecomment-2692128291
+              unoserver
               pngquant
               tesseract
               (python3.withPackages (
