From: =?utf-8?q?Marco_K=C3=B6pcke?= <marco.koepcke@tudock.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] spice-gtk: add theCapypara as maintainer
Date: Sun, 09 Aug 2026 15:12:28 +0000
Message-ID: <550821.patch.17efdb639ae6@nixpkgs.nixlore.dev>
In-Reply-To: <550821@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821/commits/17efdb639ae64799d7b70a3f37f324c863bb11eb
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spice-gtk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spice-gtk/package.nix b/pkgs/by-name/sp/spice-gtk/package.nix
index 1c1247b352ca..65de68adcc6a 100644
--- a/pkgs/by-name/sp/spice-gtk/package.nix
+++ b/pkgs/by-name/sp/spice-gtk/package.nix
@@ -192,7 +192,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     homepage = "https://www.spice-space.org/";
     license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.xeji ];
+    maintainers = [
+      lib.maintainers.xeji
+      lib.maintainers.theCapypara
+    ];
     platforms = lib.platforms.unix;
   };
 })
