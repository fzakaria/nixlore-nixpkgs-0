From: "Abus" <git@abus.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] asr-debugger: update version and meta.description to meet conventions
Date: Mon, 22 Sep 2025 06:05:56 +0000
Message-ID: <445149.patch.001c5f68f378@nixpkgs.nixlore.dev>
In-Reply-To: <445149@nixpkgs.nixlore.dev>
References: <445149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445149/commits/001c5f68f3786ac52577ccee101c367d41411fee
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asr-debugger/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/as/asr-debugger/package.nix b/pkgs/by-name/as/asr-debugger/package.nix
index 3d3554244510..eb23a088d319 100644
--- a/pkgs/by-name/as/asr-debugger/package.nix
+++ b/pkgs/by-name/as/asr-debugger/package.nix
@@ -12,12 +12,12 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "asr-debugger";
-  version = "v0.1.1";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "LiveSplit";
     repo = "asr-debugger";
-    tag = finalAttrs.version;
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8rZX2zFfafkdx+eIYGb8GwBhjTBO/FpWf9elXp9Ad0Y=";
   };
 
@@ -53,9 +53,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
-    description = "A debugger for LiveSplit One's new Auto Splitting Runtime.";
+    description = "Debugger for LiveSplit One's Auto Splitting Runtime.";
     homepage = "https://github.com/LiveSplit/asr-debugger";
-    changelog = "https://github.com/LiveSplit/asr-debugger/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/LiveSplit/asr-debugger/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       asl20
       mit
