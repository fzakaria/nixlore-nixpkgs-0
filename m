From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hittekaart: 0.2.0 -> 0.2.1
Date: Wed, 14 Oct 2026 01:19:41 +0000
Message-ID: <573843.patch.82b708dced61@nixpkgs.nixlore.dev>
In-Reply-To: <573843@nixpkgs.nixlore.dev>
References: <573843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573843/commits/82b708dced6156ac332fea1b8bc73b4c0e794c4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hittekaart/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hittekaart/package.nix b/pkgs/by-name/hi/hittekaart/package.nix
index 068e298cc28f..c95a1c913713 100644
--- a/pkgs/by-name/hi/hittekaart/package.nix
+++ b/pkgs/by-name/hi/hittekaart/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hittekaart";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromCodeberg {
     owner = "dunj3";
     repo = "hittekaart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Pp4biN20NWrTB11Bi14INl9g5VPPP79j9tbgXUe40qQ=";
+    hash = "sha256-MMHtcO55d0IRwJ1VcHj1WVPDT8N+gTrdq05hVmHUIIw=";
   };
 
-  cargoHash = "sha256-bo8PnAShrQJ9qPYk/yEhD8E0DZH2uJ427w0Wr34Xz/U=";
+  cargoHash = "sha256-Dz5EY0EW7WUpB7gsGWRHyXjDLHIdLbqHBBwemKGOWF0=";
 
   nativeBuildInputs = [ python3 ];
 
