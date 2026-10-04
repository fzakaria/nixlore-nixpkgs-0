From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.ImageExifTool: fix license
Date: Sun, 04 Oct 2026 09:33:18 +0000
Message-ID: <570101.patch.5df75d23e68a@nixpkgs.nixlore.dev>
In-Reply-To: <570101@nixpkgs.nixlore.dev>
References: <570101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570101/commits/5df75d23e68aa5b988e838ee7a01adc6f28e2d7a
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 .../development/perl-modules/ImageExifTool/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/perl-modules/ImageExifTool/default.nix b/pkgs/development/perl-modules/ImageExifTool/default.nix
index 8564af93ebed..74df5fc7c0a6 100644
--- a/pkgs/development/perl-modules/ImageExifTool/default.nix
+++ b/pkgs/development/perl-modules/ImageExifTool/default.nix
@@ -55,10 +55,12 @@ buildPerlPackage rec {
     '';
     homepage = "https://exiftool.org/";
     changelog = "https://exiftool.org/history.html";
-    license = with lib.licenses; [
-      gpl1Plus # or
-      artistic2
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        gpl1Plus
+        artistic2
+      ];
     maintainers = with lib.maintainers; [
       anthonyroussel
     ];
