From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keybase: remove redundant strictDeps, actually enable structuredAttrs
Date: Thu, 08 Oct 2026 18:35:21 +0000
Message-ID: <571820.patch.dfeab7b8ebf3@nixpkgs.nixlore.dev>
In-Reply-To: <571820@nixpkgs.nixlore.dev>
References: <571820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571820/commits/dfeab7b8ebf307b9a58387ebbe3dc6044a675d96
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keybase/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keybase/package.nix b/pkgs/by-name/ke/keybase/package.nix
index 5c7e00a9775b..02af3f41c283 100644
--- a/pkgs/by-name/ke/keybase/package.nix
+++ b/pkgs/by-name/ke/keybase/package.nix
@@ -26,8 +26,7 @@ buildGoModule (finalAttrs: {
   };
   vendorHash = "sha256-OGavtp0vYqK0D4P+ypVyEF8GsvDvfIDQXsjlKmpKJJ4=";
 
-  strictDeps = true;
-  structuredAttrs = true;
+  __structuredAttrs = true;
 
   patches = [
     (replaceVars ./fix-paths-keybase.patch {
