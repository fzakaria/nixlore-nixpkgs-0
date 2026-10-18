From: "Michael Vorburger" <mike@vorburger.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscreen: Fix clearly bad homepage #security
Date: Sun, 18 Oct 2026 22:20:51 +0000
Message-ID: <575766.patch.aa5b0c630d3c@nixpkgs.nixlore.dev>
In-Reply-To: <575766@nixpkgs.nixlore.dev>
References: <575766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575766/commits/aa5b0c630d3c58627a851c60f25b86a30cba2a9e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://openscreen.vercel.app is clearly not (no longer, likely) an actively maintained homepage of https://github.com/siddharthvaddem/openscreen, so it would be good to replace this; incl. for security reasons.
(cherry picked from commit edb60e0c84875a6031729abd249e6766020a8791)
---
 pkgs/by-name/op/openscreen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
index 87e810e0a033..47d2f7854bbf 100644
--- a/pkgs/by-name/op/openscreen/package.nix
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -117,7 +117,7 @@ buildNpmPackage (finalAttrs: {
 
   meta = {
     description = "Free, open-source alternative to Screen Studio (sort of)";
-    homepage = "https://openscreen.vercel.app";
+    homepage = "https://github.com/siddharthvaddem/openscreen";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       Renna42
