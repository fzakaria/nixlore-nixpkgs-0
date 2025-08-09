From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] virglrenderer: add normalcea as maintainer
Date: Sat, 09 Aug 2025 04:51:34 +0000
Message-ID: <432171.patch.c20d9c02ec03@nixpkgs.nixlore.dev>
In-Reply-To: <432171@nixpkgs.nixlore.dev>
References: <432171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432171/commits/c20d9c02ec03c312fae248f51b437c18476937c1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virglrenderer/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index b7f7f9fd69c4..9bbd7582d6a7 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -76,6 +76,9 @@ stdenv.mkDerivation rec {
     homepage = "https://virgil3d.github.io/";
     license = licenses.mit;
     platforms = platforms.unix;
-    maintainers = [ maintainers.xeji ];
+    maintainers = [
+      maintainers.xeji
+      maintainers.normalcea
+    ];
   };
 }
