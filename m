From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/53] container2wasm: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:29 +0000
Message-ID: <514908.patch.177a83a43d02@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/177a83a43d0202786f7be1421edcd08297d2277d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/container2wasm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/container2wasm/package.nix b/pkgs/by-name/co/container2wasm/package.nix
index 3c8a4ea6d035..697b4b815a09 100644
--- a/pkgs/by-name/co/container2wasm/package.nix
+++ b/pkgs/by-name/co/container2wasm/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
   version = "0.8.3";
 
   src = fetchFromGitHub {
-    owner = "ktock";
+    owner = "container2wasm";
     repo = "container2wasm";
     tag = "v${finalAttrs.version}";
     hash = "sha256-cE/cKMMslu4GGVV3aRcdsu7cTdsVABZLs8GX6ihgW38=";
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/ktock/container2wasm/version.Version=${finalAttrs.version}"
+    "-X=github.com/container2wasm/container2wasm/version.Version=${finalAttrs.version}"
   ];
 
   subPackages = [
@@ -29,8 +29,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Container to WASM converter";
-    homepage = "https://github.com/ktock/container2wasm";
-    changelog = "https://github.com/ktock/container2wasm/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/container2wasm/container2wasm";
+    changelog = "https://github.com/container2wasm/container2wasm/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dit7ya ];
     mainProgram = "c2w";
