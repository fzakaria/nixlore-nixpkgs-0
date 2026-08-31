From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zuban: 0.9.1 -> 0.10.2
Date: Mon, 31 Aug 2026 02:38:58 +0000
Message-ID: <558219.patch.42d883135e5a@nixpkgs.nixlore.dev>
In-Reply-To: <558219@nixpkgs.nixlore.dev>
References: <558219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558219/commits/42d883135e5a0b3e737aeb11124cf9695e6f4866
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zuban/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zu/zuban/package.nix b/pkgs/by-name/zu/zuban/package.nix
index 63b562acb99f..9ad841562ad0 100644
--- a/pkgs/by-name/zu/zuban/package.nix
+++ b/pkgs/by-name/zu/zuban/package.nix
@@ -9,13 +9,13 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zuban";
 
-  version = "0.9.1";
+  version = "0.10.2";
 
   src = fetchFromGitHub {
     owner = "zubanls";
     repo = "zuban";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-06NECIV6f1kFspWMMOQ4C+t83ESwv8CVuoShH4G0VyU=";
+    hash = "sha256-KRCKZ/BktOlxzBuAhLMQzHF1Vbt/dLkSRzcLNHZWvG4=";
     fetchSubmodules = true;
   };
 
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildAndTestSubdir = "crates/zuban";
 
-  cargoHash = "sha256-m5d5Q/fv3yAlUT8ILaA54uQe6FVrKFk5YGXX97ln1p0=";
+  cargoHash = "sha256-Rkg1OH4M5dV5O52Jj8KGaNCixq7LdNVS4GkG4qpGKHQ=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
