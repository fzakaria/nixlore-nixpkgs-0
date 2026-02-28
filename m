From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyzy: 1.1-unstable-2023-02-28 -> 1.1-unstable-2026-02-28
Date: Sat, 28 Feb 2026 15:14:41 +0000
Message-ID: <495230.patch.e3dd9395f82e@nixpkgs.nixlore.dev>
In-Reply-To: <495230@nixpkgs.nixlore.dev>
References: <495230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495230/commits/e3dd9395f82e95fb51fd13deb2ab80e448432bef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyzy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyzy/package.nix b/pkgs/by-name/py/pyzy/package.nix
index 4d545d325c7a..fdfac580ad86 100644
--- a/pkgs/by-name/py/pyzy/package.nix
+++ b/pkgs/by-name/py/pyzy/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "pyzy";
-  version = "1.1-unstable-2023-02-28";
+  version = "1.1-unstable-2026-02-28";
 
   src = fetchFromGitHub {
     owner = "openSUSE";
     repo = "pyzy";
-    rev = "ec719d053bd491ec64fe68fe0d1699ca6039ad80";
-    hash = "sha256-wU7EgP/CPNhBx9N7mOu0WdnoLazzpQtbRxmBKrTUbKM=";
+    rev = "5ac51d833777a881e80f0b23d704345cf0feb0d0";
+    hash = "sha256-OiFdog34kjmgF2DCnA8LjlZseZPQ8iCYQD4HZKNnCVU=";
   };
 
   nativeBuildInputs = [
