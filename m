From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellijPlugins.zjframes: 0.24.0 -> 0.25.0
Date: Sat, 05 Sep 2026 01:52:59 +0000
Message-ID: <560077.patch.f1c61b42da97@nixpkgs.nixlore.dev>
In-Reply-To: <560077@nixpkgs.nixlore.dev>
References: <560077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560077/commits/f1c61b42da974041b180d34747305babc9e8407b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix b/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix
index d6897fab7182..0d6755b3d19d 100644
--- a/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix
+++ b/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zjstatus";
-  version = "0.24.0";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "dj95";
     repo = "zjstatus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-duNUjFZDzQM+3BdPf+5GD4okYnYfW6vhBlRqgPLrMFc=";
+    hash = "sha256-Tn4PWTssBWTi76OaBl8bCjmMuAZAuS13zjHDJdAm3cA=";
   };
 
-  cargoHash = "sha256-2h+EvXiQyoZ3Wb9HJpnL4aZnHG0I11FYsT4WPU+ZHsE=";
+  cargoHash = "sha256-oQ0GzTHpmrG/+Uyw11Uztbz+k3PwnWwECaNa+YSwQaw=";
 
   cargoBuildFlags = [ "--bin=${_binaryName}" ];
 
