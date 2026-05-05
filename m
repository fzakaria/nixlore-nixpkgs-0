From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-jump: drop obsolete preFixup
Date: Tue, 05 May 2026 08:47:46 +0000
Message-ID: <516788.patch.9a5df82a5c34@nixpkgs.nixlore.dev>
In-Reply-To: <516788@nixpkgs.nixlore.dev>
References: <516788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516788/commits/9a5df82a5c3418a0ff3daaafcd0e54b3faea8f1a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-jump/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/gi/git-jump/package.nix b/pkgs/by-name/gi/git-jump/package.nix
index f62d865f8573..20641aa87028 100644
--- a/pkgs/by-name/gi/git-jump/package.nix
+++ b/pkgs/by-name/gi/git-jump/package.nix
@@ -20,10 +20,6 @@ buildNpmPackage (finalAttrs: {
     installManPage git-jump.1
   '';
 
-  preFixup = ''
-    rm $out/lib/node_modules/git-jump/node_modules/.bin/{tsc,tsserver}
-  '';
-
   meta = {
     description = "Improved navigation between Git branches";
     homepage = "https://github.com/mykolaharmash/git-jump";
