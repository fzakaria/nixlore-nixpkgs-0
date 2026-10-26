From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpawolf: 1.3.0 -> 1.4.0
Date: Mon, 26 Oct 2026 05:43:54 +0000
Message-ID: <579094.patch.2449576bb985@nixpkgs.nixlore.dev>
In-Reply-To: <579094@nixpkgs.nixlore.dev>
References: <579094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579094/commits/2449576bb985d9d160aeb8aba4a8d853aa9445f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpawolf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wp/wpawolf/package.nix b/pkgs/by-name/wp/wpawolf/package.nix
index bbd0ff3ff1c0..300c06749e1e 100644
--- a/pkgs/by-name/wp/wpawolf/package.nix
+++ b/pkgs/by-name/wp/wpawolf/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wpawolf";
-  version = "1.3.0";
+  version = "1.4.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "StrongWind1";
     repo = "WPAWolf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P3egLaCq9TIDcI04aFhML1chbfbThHhkKQG0auYkmhs=";
+    hash = "sha256-SmLPc8yvU8nTz2XEYIY14TzRSzS7AE+9nKGjPVA2PZc=";
   };
 
-  cargoHash = "sha256-RNZUoxj9aEABmbTwfz+EAa2SUu3Ogo11pFQsB+NxNfM=";
+  cargoHash = "sha256-QwBSCp6yG5bAikoEEsy1RDdgQtdDy7D9LlVv2IB2vHs=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
