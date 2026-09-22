From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delayarchitect: fix license
Date: Tue, 22 Sep 2026 18:17:40 +0000
Message-ID: <565965.patch.2eef2f328f95@nixpkgs.nixlore.dev>
In-Reply-To: <565965@nixpkgs.nixlore.dev>
References: <565965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565965/commits/2eef2f328f95ebc57af8a0e78f9bf322f606110a
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delayarchitect/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/delayarchitect/package.nix b/pkgs/by-name/de/delayarchitect/package.nix
index 0646e77ffd3a..886b79da89a2 100644
--- a/pkgs/by-name/de/delayarchitect/package.nix
+++ b/pkgs/by-name/de/delayarchitect/package.nix
@@ -60,6 +60,6 @@ stdenv.mkDerivation {
     description = "Visual, musical editor for delay effects";
     maintainers = [ lib.maintainers.magnetophon ];
     platforms = lib.platforms.all;
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.bsd2;
   };
 }
