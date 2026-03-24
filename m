From: "Sav Tripodi" <sav@sanico.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sqlitebrowser: add maintainer savtrip
Date: Tue, 24 Mar 2026 11:18:06 +0000
Message-ID: <503005.patch.699b828909ab@nixpkgs.nixlore.dev>
In-Reply-To: <503005@nixpkgs.nixlore.dev>
References: <503005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503005/commits/699b828909abd4b0b0aa32ed85acf173a0760fcf
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlitebrowser/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlitebrowser/package.nix b/pkgs/by-name/sq/sqlitebrowser/package.nix
index b4f18bf67981..8cf6b67850d2 100644
--- a/pkgs/by-name/sq/sqlitebrowser/package.nix
+++ b/pkgs/by-name/sq/sqlitebrowser/package.nix
@@ -87,7 +87,10 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "sqlitebrowser";
     homepage = "https://sqlitebrowser.org/";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ peterhoeg ];
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      savtrip
+    ];
     platforms = lib.platforms.unix;
   };
 })
