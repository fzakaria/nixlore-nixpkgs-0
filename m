From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlboiler-crdb: set license
Date: Tue, 05 May 2026 19:14:00 +0000
Message-ID: <516990.patch.b5702359f00e@nixpkgs.nixlore.dev>
In-Reply-To: <516990@nixpkgs.nixlore.dev>
References: <516990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516990/commits/b5702359f00e0274bd7773bab40564d97a475beb
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reason: could not find a license in the source code
---
 pkgs/by-name/sq/sqlboiler-crdb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sq/sqlboiler-crdb/package.nix b/pkgs/by-name/sq/sqlboiler-crdb/package.nix
index e3fdb1e00d7a..53e22d98c956 100644
--- a/pkgs/by-name/sq/sqlboiler-crdb/package.nix
+++ b/pkgs/by-name/sq/sqlboiler-crdb/package.nix
@@ -25,5 +25,6 @@ buildGoModule {
     homepage = "https://github.com/glerchundi/sqlboiler-crdb/";
     maintainers = with lib.maintainers; [ dgollings ];
     platforms = lib.platforms.unix;
+    license = lib.licenses.unfree;
   };
 }
