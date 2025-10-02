From: "AsciiMoth" <ascii@moth.contact>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] version-cli: clean up pkg description
Date: Thu, 02 Oct 2025 12:02:05 +0000
Message-ID: <447980.patch.6231ab4cee41@nixpkgs.nixlore.dev>
In-Reply-To: <447980@nixpkgs.nixlore.dev>
References: <447980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447980/commits/6231ab4cee4174f7e558ba4ba357674a92e58753
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/version-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/version-cli/package.nix b/pkgs/by-name/ve/version-cli/package.nix
index cf6b9cb0d1fa..5973c28c84b3 100644
--- a/pkgs/by-name/ve/version-cli/package.nix
+++ b/pkgs/by-name/ve/version-cli/package.nix
@@ -24,7 +24,7 @@ buildGoModule rec {
   '';
 
   meta = {
-    description = "Multi-source semantic version management tool ";
+    description = "Multi-source semantic version management tool";
     homepage = "https://github.com/asciimoth/version";
     maintainers = with lib.maintainers; [ asciimoth ];
     license = with lib.licenses; [
