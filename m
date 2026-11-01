From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfjs: 6.4.299 -> 6.5.438
Date: Sun, 01 Nov 2026 19:56:07 +0000
Message-ID: <581901.patch.2ba4451e6f88@nixpkgs.nixlore.dev>
In-Reply-To: <581901@nixpkgs.nixlore.dev>
References: <581901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581901/commits/2ba4451e6f88e60bb03173b3b894af2eb338434a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfjs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfjs/package.nix b/pkgs/by-name/pd/pdfjs/package.nix
index e65518609a90..38f804fd17f3 100644
--- a/pkgs/by-name/pd/pdfjs/package.nix
+++ b/pkgs/by-name/pd/pdfjs/package.nix
@@ -6,14 +6,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pdfjs";
-  version = "6.4.299";
+  version = "6.5.438";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://github.com/mozilla/pdf.js/releases/download/v${finalAttrs.version}/pdfjs-${finalAttrs.version}-dist.zip";
-    hash = "sha256-UHMYW6fHRL7by4sP7NXE5NuTKtmUPfInK6KunbnP88w=";
+    hash = "sha256-KNYi+V7BD9yN6+YaJ8hvMncFMUBDEtRSQx7rVt2+TlI=";
     stripRoot = false;
   };
 
