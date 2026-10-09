From: "Michael Vorburger" <mike@vorburger.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscreen: Fix clearly bad homepage #security
Date: Fri, 09 Oct 2026 19:17:23 +0000
Message-ID: <572221.patch.edb60e0c8487@nixpkgs.nixlore.dev>
In-Reply-To: <572221@nixpkgs.nixlore.dev>
References: <572221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572221/commits/edb60e0c84875a6031729abd249e6766020a8791
X-GitHub-Login: vorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://openscreen.vercel.app is clearly not (no longer, likely) an actively maintained homepage of https://github.com/siddharthvaddem/openscreen, so it would be good to replace this; incl. for security reasons.
---
 pkgs/by-name/op/openscreen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
index a7da92664bae..00d900702312 100644
--- a/pkgs/by-name/op/openscreen/package.nix
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -117,7 +117,7 @@ buildNpmPackage (finalAttrs: {
 
   meta = {
     description = "Free, open-source alternative to Screen Studio (sort of)";
-    homepage = "https://openscreen.vercel.app";
+    homepage = "https://github.com/siddharthvaddem/openscreen";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       etiennelescot
