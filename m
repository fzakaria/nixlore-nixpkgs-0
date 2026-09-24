From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foundry: 1.8.1 -> 1.8.3
Date: Thu, 24 Sep 2026 08:31:43 +0000
Message-ID: <566420.patch.5d30ea2110a1@nixpkgs.nixlore.dev>
In-Reply-To: <566420@nixpkgs.nixlore.dev>
References: <566420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566420/commits/5d30ea2110a1ec4e27b19ca8a778c2de312c023c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foundry/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
index 1ce075e058d0..b30e39764b1f 100644
--- a/pkgs/by-name/fo/foundry/package.nix
+++ b/pkgs/by-name/fo/foundry/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "foundry";
-  version = "1.8.1";
+  version = "1.8.3";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "foundry-rs";
     repo = "foundry";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-klIOiuK9rpYtL56RMWum71XH6XlZQDWHSg347SHMcQM=";
+    hash = "sha256-/UC63d4Avf4E77193j+giDrMtykcdxl4OJVXTxljq+s=";
   };
 
-  cargoHash = "sha256-u3QuzSnmj/ppOsz737jN0VtbiouCn2XQWAylH0z6OlQ=";
+  cargoHash = "sha256-DEzamQA5BI2wfln47XEcjf+NkmVBFdO14KFXOpX+H6s=";
 
   strictDeps = true;
 
