From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aurulent-sans: add pancaek as maintainer
Date: Sat, 20 Jun 2026 20:25:26 +0000
Message-ID: <533723.patch.66d04231d742@nixpkgs.nixlore.dev>
In-Reply-To: <533723@nixpkgs.nixlore.dev>
References: <533723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533723/commits/66d04231d742c3c28703f90cd7d48fcff56cf488
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aurulent-sans/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/aurulent-sans/package.nix b/pkgs/by-name/au/aurulent-sans/package.nix
index 4dd1754302ac..6ffa590a1c8f 100644
--- a/pkgs/by-name/au/aurulent-sans/package.nix
+++ b/pkgs/by-name/au/aurulent-sans/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation rec {
     description = "Aurulent Sans";
     longDescription = "Aurulent Sans is a humanist sans serif intended to be used as an interface font.";
     homepage = "http://delubrum.org/";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ pancaek ];
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
   };
