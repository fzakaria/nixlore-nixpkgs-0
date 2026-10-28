From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-menus: 6.6.0 -> 6.8.0
Date: Wed, 28 Oct 2026 00:48:56 +0000
Message-ID: <579871.patch.cf60ea535c07@nixpkgs.nixlore.dev>
In-Reply-To: <579871@nixpkgs.nixlore.dev>
References: <579871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579871/commits/cf60ea535c0790290c975d08aaa08b3d791c9599
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-menus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-menus/package.nix b/pkgs/by-name/ci/cinnamon-menus/package.nix
index 9900ff162e47..35fc71d80450 100644
--- a/pkgs/by-name/ci/cinnamon-menus/package.nix
+++ b/pkgs/by-name/ci/cinnamon-menus/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-menus";
-  version = "6.6.0";
+  version = "6.8.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-menus";
     tag = finalAttrs.version;
-    hash = "sha256-vjgWPFNmRkJWynimvBuxCxLK5C7tQxqJ5Y4dkZXSDSA=";
+    hash = "sha256-mNcT3yR6ilDUkYlYgtL4Ni+T2fZa3LLa+kjtrmcBH/A=";
   };
 
   buildInputs = [
