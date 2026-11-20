From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xprintidle: 0.3.0 -> 0.4.0
Date: Fri, 20 Nov 2026 12:31:09 +0000
Message-ID: <590841.patch.81f1cf20ff0e@nixpkgs.nixlore.dev>
In-Reply-To: <590841@nixpkgs.nixlore.dev>
References: <590841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590841/commits/81f1cf20ff0e6e0a22b06245d2409e0a4f413ed0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xprintidle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xprintidle/package.nix b/pkgs/by-name/xp/xprintidle/package.nix
index 8928cf4db061..da403e8b7160 100644
--- a/pkgs/by-name/xp/xprintidle/package.nix
+++ b/pkgs/by-name/xp/xprintidle/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xprintidle";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "g0hl1n";
     repo = "xprintidle";
     rev = finalAttrs.version;
-    sha256 = "sha256-MawkT4RconRDDCNnaWMxU18lK34ywcebbiHlYeZn/lc=";
+    sha256 = "sha256-I5lCIlQVvmZ5RM5ECXGbwtiWi9hXCQz2sil03AGlnlE=";
   };
 
   nativeBuildInputs = [
