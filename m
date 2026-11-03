From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] function-runner: 9.2.2 -> 9.2.3
Date: Tue, 03 Nov 2026 02:56:43 +0000
Message-ID: <582523.patch.03b19c7a1178@nixpkgs.nixlore.dev>
In-Reply-To: <582523@nixpkgs.nixlore.dev>
References: <582523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582523/commits/03b19c7a1178d1c7e2991bcab612a20afe116212
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/function-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/function-runner/package.nix b/pkgs/by-name/fu/function-runner/package.nix
index 6ce627cee22d..e53d3b06854f 100644
--- a/pkgs/by-name/fu/function-runner/package.nix
+++ b/pkgs/by-name/fu/function-runner/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "function-runner";
-  version = "9.2.2";
+  version = "9.2.3";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Shopify";
     repo = "function-runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OcdyzMUcUMVyA7fhSFcgl/9ITq67HckZO54sR3opFZo=";
+    hash = "sha256-3oXz9o9riY8P0dAdBMJzRE7FEP3janrfBLLff1J9Lu0=";
   };
 
-  cargoHash = "sha256-9HIaxkq3viBcy9GqtMZ1RHh5XsRmvy9LCL+xpu9swyo=";
+  cargoHash = "sha256-31X0+7RJcpw4O8SZISQpzN/r7OOcrR8XOYlSSQwvxsU=";
 
   nativeBuildInputs = [
     pkg-config
