From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] file: add mdaniels5757 as co-maintainer
Date: Sun, 20 Sep 2026 02:08:19 +0000
Message-ID: <565106.patch.ebb9ee0fef2b@nixpkgs.nixlore.dev>
In-Reply-To: <565106@nixpkgs.nixlore.dev>
References: <565106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565106/commits/ebb9ee0fef2b237d2f9572defa0ab840b9fcce0b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/file/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/file/package.nix b/pkgs/by-name/fi/file/package.nix
index 37516e53fe1e..c2b339fbfbce 100644
--- a/pkgs/by-name/fi/file/package.nix
+++ b/pkgs/by-name/fi/file/package.nix
@@ -64,7 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://darwinsys.com/file";
     description = "Program that shows the type of files";
-    maintainers = with lib.maintainers; [ doronbehar ];
+    maintainers = with lib.maintainers; [
+      doronbehar
+      mdaniels5757
+    ];
     license = lib.licenses.bsd2;
     pkgConfigModules = [ "libmagic" ];
     platforms = lib.platforms.all;
