From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zuban: 0.10.2 -> 0.11.2
Date: Sat, 28 Nov 2026 15:35:47 +0000
Message-ID: <594609.patch.6848c589257b@nixpkgs.nixlore.dev>
In-Reply-To: <594609@nixpkgs.nixlore.dev>
References: <594609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594609/commits/6848c589257b224dd9260a9e8e246562d03a1e1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zuban/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zu/zuban/package.nix b/pkgs/by-name/zu/zuban/package.nix
index 9ad841562ad0..29d3b7cadfd9 100644
--- a/pkgs/by-name/zu/zuban/package.nix
+++ b/pkgs/by-name/zu/zuban/package.nix
@@ -9,13 +9,13 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zuban";
 
-  version = "0.10.2";
+  version = "0.11.2";
 
   src = fetchFromGitHub {
     owner = "zubanls";
     repo = "zuban";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KRCKZ/BktOlxzBuAhLMQzHF1Vbt/dLkSRzcLNHZWvG4=";
+    hash = "sha256-qbJUXOUmhoLlLD3HsQHq2IGmO7A9ABKfzR4sZ/7EMMQ=";
     fetchSubmodules = true;
   };
 
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildAndTestSubdir = "crates/zuban";
 
-  cargoHash = "sha256-Rkg1OH4M5dV5O52Jj8KGaNCixq7LdNVS4GkG4qpGKHQ=";
+  cargoHash = "sha256-whlWW3rjLwNJC4JtwkdiQBdCT9fTOgNm0U6jnWx6ho8=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
