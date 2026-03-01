From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bzmenu: 0.3.0 -> 0.4.0
Date: Sun, 01 Mar 2026 00:40:25 +0000
Message-ID: <495367.patch.2423e417419d@nixpkgs.nixlore.dev>
In-Reply-To: <495367@nixpkgs.nixlore.dev>
References: <495367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495367/commits/2423e417419dbf4b5a7e502b2df377e3395f4217
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bz/bzmenu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bz/bzmenu/package.nix b/pkgs/by-name/bz/bzmenu/package.nix
index 7264a89dbb50..9fc703e776fe 100644
--- a/pkgs/by-name/bz/bzmenu/package.nix
+++ b/pkgs/by-name/bz/bzmenu/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bzmenu";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "e-tho";
     repo = "bzmenu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5Xb/7DhwZ3hLO1rAceMaR3ifgI36Sn+W+S7PN8EOdOQ=";
+    hash = "sha256-O8SC/dfAo1fxnYuaXTTFJCHxOVQgU0sWNdF8lcxdrlU=";
   };
 
-  cargoHash = "sha256-zTwgWk5ix1TGTi8rZjznJqdHbgnRHjA42Ly7PQQiMZw=";
+  cargoHash = "sha256-uoemik9dkAXhpTZ2BBy1aGpwa/WjJ4smLIbtJ8DmNzk=";
 
   nativeBuildInputs = [
     pkg-config
