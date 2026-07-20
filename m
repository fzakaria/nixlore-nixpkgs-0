From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellijPlugins.zjstatus: 0.23.0 -> 0.24.0
Date: Mon, 20 Jul 2026 13:59:42 +0000
Message-ID: <543861.patch.d831ab200414@nixpkgs.nixlore.dev>
In-Reply-To: <543861@nixpkgs.nixlore.dev>
References: <543861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543861/commits/d831ab2004145a8590330d889cec95bb920f4aba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix b/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix
index d9418642f7a8..d6897fab7182 100644
--- a/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix
+++ b/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zjstatus";
-  version = "0.23.0";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "dj95";
     repo = "zjstatus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sjMs63OaRhwCrl46v1A+K2EJdqnw63Pc7BMnHqiU790=";
+    hash = "sha256-duNUjFZDzQM+3BdPf+5GD4okYnYfW6vhBlRqgPLrMFc=";
   };
 
-  cargoHash = "sha256-jg7EpcA3o/Qdb1eIspZQI3TX3+7gc3YX+FB4l4FZX44=";
+  cargoHash = "sha256-2h+EvXiQyoZ3Wb9HJpnL4aZnHG0I11FYsT4WPU+ZHsE=";
 
   cargoBuildFlags = [ "--bin=${_binaryName}" ];
 
