From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unixodbc: add hythera as maintainer
Date: Sun, 05 Apr 2026 17:58:51 +0000
Message-ID: <507014.patch.2020c2f5f460@nixpkgs.nixlore.dev>
In-Reply-To: <507014@nixpkgs.nixlore.dev>
References: <507014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507014/commits/2020c2f5f460be1621f8f0efb9854ae936e8640a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unixodbc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unixodbc/package.nix b/pkgs/by-name/un/unixodbc/package.nix
index 8cd6072ae3bc..0bd77295c661 100644
--- a/pkgs/by-name/un/unixodbc/package.nix
+++ b/pkgs/by-name/un/unixodbc/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "ODBC driver manager for Unix";
     homepage = "https://www.unixodbc.org/";
     license = lib.licenses.lgpl2;
+    maintainers = with lib.maintainers; [ hythera ];
     platforms = lib.platforms.unix;
   };
 })
