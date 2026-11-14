From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <647437+gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] githooks: fix comment typo
Date: Sat, 14 Nov 2026 16:02:21 +0000
Message-ID: <588250.patch.c0909b28ed62@nixpkgs.nixlore.dev>
In-Reply-To: <588250@nixpkgs.nixlore.dev>
References: <588250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588250/commits/c0909b28ed62fdeec60311f2b6353d725f718939
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/githooks/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/githooks/package.nix b/pkgs/by-name/gi/githooks/package.nix
index db0546644982..2cf6563083c8 100644
--- a/pkgs/by-name/gi/githooks/package.nix
+++ b/pkgs/by-name/gi/githooks/package.nix
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
   buildInputs = [ git ];
 
   ldflags = [
-    "-s" # Disable symbole table.
+    "-s" # Disable symbol table.
     "-w" # Disable DWARF generation.
   ];
 
