From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] unixodbc: add hythera as maintainer
Date: Sun, 19 Apr 2026 19:34:18 +0000
Message-ID: <511530.patch.9a6dc1137234@nixpkgs.nixlore.dev>
In-Reply-To: <511530@nixpkgs.nixlore.dev>
References: <511530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511530/commits/9a6dc11372344969fec7a4760977f10dec11130b
X-GitHub-Login: sarahec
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
