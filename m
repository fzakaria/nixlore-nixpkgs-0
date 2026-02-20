From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux-libertine-g: adopt
Date: Fri, 20 Feb 2026 04:23:51 +0000
Message-ID: <492357.patch.e31a21455388@nixpkgs.nixlore.dev>
In-Reply-To: <492357@nixpkgs.nixlore.dev>
References: <492357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492357/commits/e31a21455388a7db5a177765a7a3f140f3e3ebd7
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-libertine-g/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linux-libertine-g/package.nix b/pkgs/by-name/li/linux-libertine-g/package.nix
index fe25b5061414..b8f2cb13a868 100644
--- a/pkgs/by-name/li/linux-libertine-g/package.nix
+++ b/pkgs/by-name/li/linux-libertine-g/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Graphite versions of Linux Libertine and Linux Biolinum font families for LibreOffice and OpenOffice.org";
     homepage = "https://numbertext.org/linux/";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ qweered ];
     license = lib.licenses.ofl;
   };
 })
