From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] hullcaster: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:46 +0000
Message-ID: <472429.patch.b0853568396a@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/b0853568396a086d5eef5f86906d677544cb4fe6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hullcaster/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hu/hullcaster/package.nix b/pkgs/by-name/hu/hullcaster/package.nix
index 7919a88a2630..c8e2775ada0d 100644
--- a/pkgs/by-name/hu/hullcaster/package.nix
+++ b/pkgs/by-name/hu/hullcaster/package.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
 
   # work around error: Could not create filepath: /homeless-shelter/.local/share
   checkFlags = [
-    "--skip gpodder::tests::gpodder"
+    "--skip=gpodder::tests::gpodder"
   ];
 
   meta = {
