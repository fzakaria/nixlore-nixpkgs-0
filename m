From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jay: 1.15.0 -> 1.15.1
Date: Mon, 16 Nov 2026 03:31:15 +0000
Message-ID: <588871.patch.736141019e37@nixpkgs.nixlore.dev>
In-Reply-To: <588871@nixpkgs.nixlore.dev>
References: <588871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588871/commits/736141019e37e5b2bf5f7ce89d3766433c8c9804
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jay/package.nix b/pkgs/by-name/ja/jay/package.nix
index 41a6b3365afc..3a821ae4e59f 100644
--- a/pkgs/by-name/ja/jay/package.nix
+++ b/pkgs/by-name/ja/jay/package.nix
@@ -20,16 +20,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jay";
-  version = "1.15.0";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "mahkoh";
     repo = "jay";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-QLwpRbedt5a0gq9Q0Dr3LBq2dxeJivNQQQaVJP5CEhw=";
+    sha256 = "sha256-Fa3nQ0TQtYeTk0N/qSD4hO13BYddfEs9vxP49Rw++tU=";
   };
 
-  cargoHash = "sha256-U4lK/J6WrGHzvGVdr/ZYEr0NOzVsZzS8e4ioLqLDdM4=";
+  cargoHash = "sha256-PkSD687FNYB0llWaul8sM8jBXQelKn4JZpcstUJobN0=";
 
   nativeBuildInputs = [
     autoPatchelfHook
