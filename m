From: "Alexander Ben Nasrallah" <neosimsim@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mysql-connector-python: drop self from maintainers
Date: Tue, 27 Oct 2026 04:35:21 +0000
Message-ID: <579530.patch.0372c16de145@nixpkgs.nixlore.dev>
In-Reply-To: <579530@nixpkgs.nixlore.dev>
References: <579530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579530/commits/0372c16de145c9dd8ad65f892d771843816f370b
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mysql-connector-python/default.nix         | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mysql-connector-python/default.nix b/pkgs/development/python-modules/mysql-connector-python/default.nix
index 07b3c077f025..76b3249ecd32 100644
--- a/pkgs/development/python-modules/mysql-connector-python/default.nix
+++ b/pkgs/development/python-modules/mysql-connector-python/default.nix
@@ -68,8 +68,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/mysql/mysql-connector-python";
     changelog = "https://raw.githubusercontent.com/mysql/mysql-connector-python/${src.tag}/CHANGES.txt";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [
-      neosimsim
-    ];
+    maintainers = [ ];
   };
 }
