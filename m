From: "James Cook" <james@jaminit.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice-bin: 26.2.4 -> 26.2.5
Date: Thu, 06 Aug 2026 18:32:54 +0000
Message-ID: <549952.patch.3467c8f3e02e@nixpkgs.nixlore.dev>
In-Reply-To: <549952@nixpkgs.nixlore.dev>
References: <549952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549952/commits/3467c8f3e02e4d9782be3077a7d81d8acaa75741
X-GitHub-Login: jamesatjaminit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/darwin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/darwin/default.nix b/pkgs/applications/office/libreoffice/darwin/default.nix
index eb613364c8f3..c82c0aa240d1 100644
--- a/pkgs/applications/office/libreoffice/darwin/default.nix
+++ b/pkgs/applications/office/libreoffice/darwin/default.nix
@@ -9,11 +9,11 @@
 let
   appName = "LibreOffice.app";
   scriptName = "soffice";
-  version = "26.2.4";
+  version = "26.2.5";
 
   dist = {
     url = "https://download.documentfoundation.org/libreoffice/stable/${version}/mac/aarch64/LibreOffice_${version}_MacOS_aarch64.dmg";
-    sha256 = "64e0ad05564554eeee639d49b08b20908a38d4722ec95f1620d05c99bcbe9fb1";
+    sha256 = "sha256-yZ+0/ldEN/xMuCCkyhUnG8oyWSCGH3E5hYs21/nfeK0=";
   };
 in
 stdenvNoCC.mkDerivation {
