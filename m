From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mssql-jdbc: add license
Date: Fri, 11 Sep 2026 01:37:27 +0000
Message-ID: <562070.patch.fe6e3cab67c1@nixpkgs.nixlore.dev>
In-Reply-To: <562070@nixpkgs.nixlore.dev>
References: <562070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562070/commits/fe6e3cab67c1436f8332cd0ed85d34f1c026f2a6
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mssql/jdbc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/mssql/jdbc/default.nix b/pkgs/servers/sql/mssql/jdbc/default.nix
index dbcd455fb4fc..014077667538 100644
--- a/pkgs/servers/sql/mssql/jdbc/default.nix
+++ b/pkgs/servers/sql/mssql/jdbc/default.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation rec {
   meta = {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
   };
 }
