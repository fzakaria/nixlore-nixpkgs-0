From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/32] kdePackages.okular: add `doc` & `man` outputs
Date: Fri, 05 Jun 2026 03:11:05 +0000
Message-ID: <528199.patch.d156402934d7@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/d156402934d73c95326aeff2498a71912e691879
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/okular/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/okular/default.nix b/pkgs/kde/gear/okular/default.nix
index 03844585e207..387a61fc737e 100644
--- a/pkgs/kde/gear/okular/default.nix
+++ b/pkgs/kde/gear/okular/default.nix
@@ -10,12 +10,17 @@
   libzip,
   djvulibre,
   ebook_tools,
-  fetchpatch,
   discount,
 }:
 mkKdeDerivation {
   pname = "okular";
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qtspeech
