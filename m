From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <57013304+kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/pu/pugio/package.nix
Date: Sun, 23 Nov 2025 11:37:57 +0000
Message-ID: <464238.patch.4fa51d887305@nixpkgs.nixlore.dev>
In-Reply-To: <464238@nixpkgs.nixlore.dev>
References: <464238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464238/commits/4fa51d887305522668b5897e8ed7ff8d27277878
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pu/pugio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pugio/package.nix b/pkgs/by-name/pu/pugio/package.nix
index 621780fbce9e..4720ead43131 100644
--- a/pkgs/by-name/pu/pugio/package.nix
+++ b/pkgs/by-name/pu/pugio/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ makeWrapper ];
 
   postFixup = ''
-    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} --prefix PATH : ${
+    wrapProgram $out/bin/pugio --prefix PATH : ${
       lib.makeBinPath [
         cargo-bloat
         graphviz
