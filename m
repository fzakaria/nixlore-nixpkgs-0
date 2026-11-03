From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixodbcDrivers.duckdb: 2.0.0.0 -> 2.0.1.0
Date: Tue, 03 Nov 2026 07:55:31 +0000
Message-ID: <582574.patch.99e1635a4470@nixpkgs.nixlore.dev>
In-Reply-To: <582574@nixpkgs.nixlore.dev>
References: <582574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582574/commits/99e1635a447050e126e2e3c527a345b654d9e29a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckdb-odbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duckdb-odbc/package.nix b/pkgs/by-name/du/duckdb-odbc/package.nix
index 14c7e6bd4ea4..f13d5cc6ac1f 100644
--- a/pkgs/by-name/du/duckdb-odbc/package.nix
+++ b/pkgs/by-name/du/duckdb-odbc/package.nix
@@ -12,13 +12,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "duckdb-odbc";
-  version = "2.0.0.0";
+  version = "2.0.1.0";
 
   src = fetchFromGitHub {
     owner = "duckdb";
     repo = "duckdb-odbc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RrRGSmiGlD2l6OXykntnMM+JevblYIcpwQEZx/lPEGU=";
+    hash = "sha256-USgsdIxTuQZY64ISi8P1v0TGZHXi7p1fyUvrGCGLtCc=";
   };
 
   nativeBuildInputs = [ cmake ];
