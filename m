From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/48] githooks: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:19 +0000
Message-ID: <571819.patch.fb203563f855@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/fb203563f855a62d5901b0473e55d27c5a5e33bb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/githooks/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gi/githooks/package.nix b/pkgs/by-name/gi/githooks/package.nix
index cfc7f23c4f97..052e6b585563 100644
--- a/pkgs/by-name/gi/githooks/package.nix
+++ b/pkgs/by-name/gi/githooks/package.nix
@@ -25,8 +25,6 @@ buildGoModule (finalAttrs: {
 
   buildInputs = [ git ];
 
-  strictDeps = true;
-
   ldflags = [
     "-s" # Disable symbole table.
     "-w" # Disable DWARF generation.
