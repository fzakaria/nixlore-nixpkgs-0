From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psqlodbc: enable structuredAttrs
Date: Wed, 04 Nov 2026 14:39:46 +0000
Message-ID: <583201.patch.3ed0dbc84e63@nixpkgs.nixlore.dev>
In-Reply-To: <583201@nixpkgs.nixlore.dev>
References: <583201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583201/commits/3ed0dbc84e6324095dab571e4902fa8f471ea41f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psqlodbc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
index 0321375dfd98..b780adc0e361 100644
--- a/pkgs/by-name/ps/psqlodbc/package.nix
+++ b/pkgs/by-name/ps/psqlodbc/package.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
     driver = "lib/psqlodbcw.so";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://odbc.postgresql.org/";
     description = "ODBC driver for PostgreSQL";
