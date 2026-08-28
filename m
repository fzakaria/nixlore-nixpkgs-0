From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passless: 0.17.0 -> 0.18.1
Date: Fri, 28 Aug 2026 15:19:00 +0000
Message-ID: <557435.patch.3d0a9972ef08@nixpkgs.nixlore.dev>
In-Reply-To: <557435@nixpkgs.nixlore.dev>
References: <557435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557435/commits/3d0a9972ef0870ffcf19f94053a09c7ad9e45036
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passless/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/passless/package.nix b/pkgs/by-name/pa/passless/package.nix
index 4abd60aac6ef..af2638f65c57 100644
--- a/pkgs/by-name/pa/passless/package.nix
+++ b/pkgs/by-name/pa/passless/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "passless";
-  version = "0.17.0";
+  version = "0.18.1";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "pando85";
     repo = "passless";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5axlo670ust9QQsayahbAe5iPEEG+WUaDZlDtWpA5FA=";
+    hash = "sha256-Av92NBT8ZX8TSY448HV4AvdfsWL7v0nMdhZWkHdL+3k=";
   };
 
-  cargoHash = "sha256-bt08Gd1eAk/vT18XcTCEBz8vV9jNZ3Nu8cx1vKQfv8k=";
+  cargoHash = "sha256-q/7yHUp6B6OcXzgvoOr9zeWYxiho19J9Rq8VwbOI+Js=";
 
   nativeBuildInputs = [
     pkg-config
