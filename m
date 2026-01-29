From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qdb: added homepage
Date: Thu, 29 Jan 2026 19:22:10 +0000
Message-ID: <485117.patch.34aed998b2af@nixpkgs.nixlore.dev>
In-Reply-To: <485117@nixpkgs.nixlore.dev>
References: <485117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485117/commits/34aed998b2af3db2050bea1bbb0f4c9a0c8d4228
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qd/qdb/package.nix b/pkgs/by-name/qd/qdb/package.nix
index f056a6697abf..6fa257d86462 100644
--- a/pkgs/by-name/qd/qdb/package.nix
+++ b/pkgs/by-name/qd/qdb/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Quick and dirty brainfuck interpreter";
     mainProgram = "qdb";
+    homepage = "https://brainfuck.com/qdb.c";
 
     # Make any use you like of this software. I can't stop you anyway. :)
     license = lib.licenses.publicDomain;
