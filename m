From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slumber: 5.3.0 -> 5.4.3
Date: Fri, 23 Oct 2026 05:49:26 +0000
Message-ID: <577675.patch.decf12ce134d@nixpkgs.nixlore.dev>
In-Reply-To: <577675@nixpkgs.nixlore.dev>
References: <577675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577675/commits/decf12ce134d9bc307e6d1c5760f5c1a25d743b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slumber/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slumber/package.nix b/pkgs/by-name/sl/slumber/package.nix
index f5d50bec41ca..f5634329a815 100644
--- a/pkgs/by-name/sl/slumber/package.nix
+++ b/pkgs/by-name/sl/slumber/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "slumber";
-  version = "5.3.0";
+  version = "5.4.3";
 
   src = fetchFromGitHub {
     owner = "LucasPickering";
     repo = "slumber";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/ijYOAM8Az/BfUNtkybASuwe9pji0MY68RhySFyVkV8=";
+    hash = "sha256-rWYJruIcaEfFZpx5k4lJetOmM4pE1bk/njAh5ZHDVuc=";
   };
 
-  cargoHash = "sha256-aUwk0Ar/yz/zHZwsjWfjhGii0kamDafbWvlysadzMNY=";
+  cargoHash = "sha256-CS9HnycoJhMKyKWEA2cx+atb1u9OKgnMWcAs2pVNKLY=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
