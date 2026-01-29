From: "unhighghlow" <132668972+unhighghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/qd/qdb/package.nix
Date: Thu, 29 Jan 2026 19:22:11 +0000
Message-ID: <485117.patch.4ed53f204471@nixpkgs.nixlore.dev>
In-Reply-To: <485117@nixpkgs.nixlore.dev>
References: <485117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485117/commits/4ed53f20447170b0426281bb21d116902bf5637a
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/qd/qdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qd/qdb/package.nix b/pkgs/by-name/qd/qdb/package.nix
index 6fa257d86462..c7f28cee61a7 100644
--- a/pkgs/by-name/qd/qdb/package.nix
+++ b/pkgs/by-name/qd/qdb/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Quick and dirty brainfuck interpreter";
     mainProgram = "qdb";
-    homepage = "https://brainfuck.com/qdb.c";
+    homepage = "https://brainfuck.org/qdb.c";
 
     # Make any use you like of this software. I can't stop you anyway. :)
     license = lib.licenses.publicDomain;
