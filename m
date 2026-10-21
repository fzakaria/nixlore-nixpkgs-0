From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixodbcDrivers.duckdb: 1.5.6.0 -> 2.0.0.0
Date: Wed, 21 Oct 2026 19:03:51 +0000
Message-ID: <576954.patch.f7d4414f51ec@nixpkgs.nixlore.dev>
In-Reply-To: <576954@nixpkgs.nixlore.dev>
References: <576954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576954/commits/f7d4414f51ec22dae2a207cb6f33574ff857e749
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckdb-odbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duckdb-odbc/package.nix b/pkgs/by-name/du/duckdb-odbc/package.nix
index 7d9c1035344f..14c7e6bd4ea4 100644
--- a/pkgs/by-name/du/duckdb-odbc/package.nix
+++ b/pkgs/by-name/du/duckdb-odbc/package.nix
@@ -12,13 +12,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "duckdb-odbc";
-  version = "1.5.6.0";
+  version = "2.0.0.0";
 
   src = fetchFromGitHub {
     owner = "duckdb";
     repo = "duckdb-odbc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EaDwmQ0kb7oZLRm5le6sz63wT4RIMX2NW4lr0RARKRU=";
+    hash = "sha256-RrRGSmiGlD2l6OXykntnMM+JevblYIcpwQEZx/lPEGU=";
   };
 
   nativeBuildInputs = [ cmake ];
