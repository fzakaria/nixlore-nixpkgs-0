From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/53] gitui: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:38 +0000
Message-ID: <514908.patch.d2c4f5f9e91e@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/d2c4f5f9e91e6b0fbc3aa2ed993953f1d1ccb7f2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitui/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/gitui/package.nix b/pkgs/by-name/gi/gitui/package.nix
index 391095adea84..971625b7b9fc 100644
--- a/pkgs/by-name/gi/gitui/package.nix
+++ b/pkgs/by-name/gi/gitui/package.nix
@@ -9,7 +9,6 @@
   cmake,
   xclip,
   nix-update-script,
-  fetchpatch,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.28.1";
 
   src = fetchFromGitHub {
-    owner = "extrawurst";
+    owner = "gitui-org";
     repo = "gitui";
     rev = "v${finalAttrs.version}";
     hash = "sha256-IyDms4ke5evtSjFZrWEy0AascA0g9rG/a9RjbBNzZwg=";
@@ -63,9 +62,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/extrawurst/gitui/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/gitui-org/gitui/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Blazing fast terminal-ui for Git written in Rust";
-    homepage = "https://github.com/extrawurst/gitui";
+    homepage = "https://github.com/gitui-org/gitui";
     license = lib.licenses.mit;
     mainProgram = "gitui";
     maintainers = with lib.maintainers; [
