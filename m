From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.vectorchord: remove useFetchCargoVendor
Date: Sat, 13 Sep 2025 17:14:09 +0000
Message-ID: <442678.patch.0d1d0b005734@nixpkgs.nixlore.dev>
In-Reply-To: <442678@nixpkgs.nixlore.dev>
References: <442678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442678/commits/0d1d0b0057349fe99d529ba8c2b9732db93c93f8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: On master this was done in a treewide change.
---
 pkgs/servers/sql/postgresql/ext/vectorchord/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
index 8b920a5e1257..e155b32960fd 100644
--- a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
@@ -57,7 +57,6 @@ buildPgrxExtension' (finalAttrs: {
     rust-jemalloc-sys'
   ];
 
-  useFetchCargoVendor = true;
   cargoHash = "sha256-8NwfsJn5dnvog3fexzLmO3v7/3+L7xtv+PHWfCCWoHY=";
 
   # Include upgrade scripts in the final package
