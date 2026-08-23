From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/6]_sdroxide:_1.4.3_=E2=86=92_1.5.0_[WiP]?=
Date: Sun, 23 Aug 2026 21:18:42 +0000
Message-ID: <555859.patch.9457406ce80a@nixpkgs.nixlore.dev>
In-Reply-To: <555859@nixpkgs.nixlore.dev>
References: <555859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555859/commits/9457406ce80a6d9dd14cde9379c433566b9da922
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdroxide/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdroxide/package.nix b/pkgs/by-name/sd/sdroxide/package.nix
index 26c5455b1859..067dc78bb368 100644
--- a/pkgs/by-name/sd/sdroxide/package.nix
+++ b/pkgs/by-name/sd/sdroxide/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sdroxide";
-  version = "1.4.3";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "dividebysandwich";
     repo = "sdroxide";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9agV8Y6Vk7CFacm8o6sPJXW23OP+5Ze7kK38QHLmOiU=";
+    hash = "sha256-obVqYyrZRzKpt2/LU0T6XPg8wa6GdegLy3NykAHCHl0=";
   };
 
-  cargoHash = "sha256-u662PZWoIWdMEfUXiViKu+vs2fagCSZ12P2RYXSx2K4=";
+  cargoHash = "sha256-RChkuoXZ/Ex45P+D+9t2ZQ2JPM3O06DpkFyrSCOe/9s=";
 
   __structuredAttrs = true;
   buildInputs = [ alsa-lib ];
