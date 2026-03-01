From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iwmenu: 0.3.0 -> 0.4.0
Date: Sun, 01 Mar 2026 02:07:23 +0000
Message-ID: <495391.patch.a8ebe52fb94a@nixpkgs.nixlore.dev>
In-Reply-To: <495391@nixpkgs.nixlore.dev>
References: <495391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495391/commits/a8ebe52fb94a9f63efdefc2971d4cfde543d982a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwmenu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iw/iwmenu/package.nix b/pkgs/by-name/iw/iwmenu/package.nix
index 34d0a39cc764..d435ba0546c1 100644
--- a/pkgs/by-name/iw/iwmenu/package.nix
+++ b/pkgs/by-name/iw/iwmenu/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iwmenu";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "e-tho";
     repo = "iwmenu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xge7olQxXrdLvtXrjOCEf4/maGmQa/OSQ38KqrOWvoY=";
+    hash = "sha256-2DprhM1gaKWqj3eORLqTuy5Qq0htI+kQhKR3rM0DL/Y=";
   };
 
-  cargoHash = "sha256-yi42BrdcAVEbkvPOyi4VxWO6F0x7vbjLZ/hLqWdeIn0=";
+  cargoHash = "sha256-PGB/gTDRSnnJMj78KtdFk9w4BWFjz2ehv0ShcRL//KA=";
 
   meta = {
     homepage = "https://github.com/e-tho/iwmenu";
