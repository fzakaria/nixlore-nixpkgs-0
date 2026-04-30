From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anders: remove myself from maintainers
Date: Thu, 30 Apr 2026 11:12:04 +0000
Message-ID: <515032.patch.b91f3ba0c232@nixpkgs.nixlore.dev>
In-Reply-To: <515032@nixpkgs.nixlore.dev>
References: <515032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515032/commits/b91f3ba0c23291a81297f78e708a2c07f180588b
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anders/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anders/package.nix b/pkgs/by-name/an/anders/package.nix
index e9cfa9dbd506..aa2b78bad5bb 100644
--- a/pkgs/by-name/an/anders/package.nix
+++ b/pkgs/by-name/an/anders/package.nix
@@ -27,6 +27,6 @@ ocamlPackages.buildDunePackage rec {
     mainProgram = "anders";
     homepage = "https://homotopy.dev/";
     license = lib.licenses.isc;
-    maintainers = [ lib.maintainers.suhr ];
+    maintainers = [ ];
   };
 }
