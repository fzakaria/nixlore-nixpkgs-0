From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpnote: 1.27.3 -> 1.27.4
Date: Sat, 14 Nov 2026 09:59:54 +0000
Message-ID: <588051.patch.0af1ecf77b9e@nixpkgs.nixlore.dev>
In-Reply-To: <588051@nixpkgs.nixlore.dev>
References: <588051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588051/commits/0af1ecf77b9e3def2dbfeafdb20ad83dc8d344ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpnote/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
index 29deff973743..967e85476cb3 100644
--- a/pkgs/by-name/tp/tpnote/package.nix
+++ b/pkgs/by-name/tp/tpnote/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tpnote";
-  version = "1.27.3";
+  version = "1.27.4";
 
   src = fetchFromGitHub {
     owner = "getreu";
     repo = "tp-note";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PsiVUtZ122cVvA/ADs71G/zQaUiSfLTKiFUneQ4fzVg=";
+    hash = "sha256-1xrsQGhAsql/BOAX1tGb4WMkvBhKcFWlf0otdTXijmE=";
   };
 
-  cargoHash = "sha256-Bd8FeNBY7txT+6wcNg65vbLaZDqEHY4mfsHbkwdru68=";
+  cargoHash = "sha256-62cNikbMHj5Bg3l6pvjhi04huU92xP2WSk23EboY2UA=";
 
   nativeBuildInputs = [
     cmake
