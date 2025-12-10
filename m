From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdfsam-basic: add doronbehar to maintainers
Date: Wed, 10 Dec 2025 12:12:10 +0000
Message-ID: <469571.patch.a61904dfa157@nixpkgs.nixlore.dev>
In-Reply-To: <469571@nixpkgs.nixlore.dev>
References: <469571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469571/commits/a61904dfa1570c6d36aadeb55a764deacf46012b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfsam-basic/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdfsam-basic/package.nix b/pkgs/by-name/pd/pdfsam-basic/package.nix
index f6b12b600ba7..4f687d017bde 100644
--- a/pkgs/by-name/pd/pdfsam-basic/package.nix
+++ b/pkgs/by-name/pd/pdfsam-basic/package.nix
@@ -92,6 +92,9 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = lib.licenses.agpl3Plus;
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ _1000101 ];
+    maintainers = with lib.maintainers; [
+      doronbehar
+      _1000101
+    ];
   };
 })
