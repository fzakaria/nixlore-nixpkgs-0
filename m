From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.kasts: switch from taglib_1 to taglib
Date: Mon, 07 Dec 2026 00:50:40 +0000
Message-ID: <598529.patch.ed7dd3bcb2a7@nixpkgs.nixlore.dev>
In-Reply-To: <598529@nixpkgs.nixlore.dev>
References: <598529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598529/commits/ed7dd3bcb2a787919ebb817e04ccabfae8feac75
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kasts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/gear/kasts/default.nix b/pkgs/kde/gear/kasts/default.nix
index 3f7dc2de80cc..f95ea1c80892 100644
--- a/pkgs/kde/gear/kasts/default.nix
+++ b/pkgs/kde/gear/kasts/default.nix
@@ -3,7 +3,7 @@
   qtsvg,
   qtmultimedia,
   pkg-config,
-  taglib_1,
+  taglib,
   libvlc,
 }:
 mkKdeDerivation {
@@ -13,7 +13,7 @@ mkKdeDerivation {
   extraBuildInputs = [
     qtsvg
     qtmultimedia
-    taglib_1
+    taglib
     libvlc
   ];
   meta.mainProgram = "kasts";
