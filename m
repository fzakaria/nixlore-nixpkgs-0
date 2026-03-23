From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/64] jsonplaceholder: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:24 +0000
Message-ID: <502781.patch.45ff1a5544b5@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/45ff1a5544b5e9d2c6d1832152a93d2869aacb3e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonplaceholder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/jsonplaceholder/package.nix b/pkgs/by-name/js/jsonplaceholder/package.nix
index 63b034436f34..92ad875d22e9 100644
--- a/pkgs/by-name/js/jsonplaceholder/package.nix
+++ b/pkgs/by-name/js/jsonplaceholder/package.nix
@@ -36,6 +36,6 @@ buildNpmPackage {
     description = "Simple online fake REST API server";
     homepage = "https://jsonplaceholder.typicode.com/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 }
