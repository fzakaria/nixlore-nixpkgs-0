From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sqlcheck: reduce `platforms`
Date: Tue, 14 Oct 2025 08:23:36 +0000
Message-ID: <451899.patch.07daf04299d5@nixpkgs.nixlore.dev>
In-Reply-To: <451899@nixpkgs.nixlore.dev>
References: <451899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451899/commits/07daf04299d540bf1a35c083c183528c1b3aa181
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlcheck/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlcheck/package.nix b/pkgs/by-name/sq/sqlcheck/package.nix
index fcc62322892d..71459054e513 100644
--- a/pkgs/by-name/sq/sqlcheck/package.nix
+++ b/pkgs/by-name/sq/sqlcheck/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     description = "Automatically identify anti-patterns in SQL queries";
     mainProgram = "sqlcheck";
     license = licenses.asl20;
-    platforms = platforms.all;
+    platforms = with platforms; unix ++ windows;
     maintainers = [ ];
   };
 }
