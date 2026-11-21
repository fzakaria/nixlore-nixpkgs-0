From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superfile: 1.6.0 -> 1.6.1
Date: Sat, 21 Nov 2026 18:32:49 +0000
Message-ID: <591404.patch.bcec6b22e1f5@nixpkgs.nixlore.dev>
In-Reply-To: <591404@nixpkgs.nixlore.dev>
References: <591404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591404/commits/bcec6b22e1f56b727eed1ee502e92140a3db7368
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superfile/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
index 2c2a1665495d..0483fab183ff 100644
--- a/pkgs/by-name/su/superfile/package.nix
+++ b/pkgs/by-name/su/superfile/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "superfile";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "yorukot";
     repo = "superfile";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JETdQ42vGPnpviCAR29BSdBTG+huWRr5syN5NysnAlo=";
+    hash = "sha256-YZXCowWe0R9LiNcBPWZiznnLWyPnjBnROsE2wUjJowY=";
   };
 
-  vendorHash = "sha256-d2Yo8fWJ2fj7RJrnktljY6TkEPq6Tnbdh2BM4DIAr0E=";
+  vendorHash = "sha256-L4lA3TnsPpFxcEw+lzJE6WkFSBzUCrw7WTNAZNB7OGU=";
 
   ldflags = [
     "-s"
@@ -56,7 +56,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Pretty fancy and modern terminal file manager";
     homepage = "https://github.com/yorukot/superfile";
-    changelog = "https://github.com/yorukot/superfile/blob/${finalAttrs.src.tag}/changelog.md";
+    changelog = "https://github.com/yorukot/superfile/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       redyf
