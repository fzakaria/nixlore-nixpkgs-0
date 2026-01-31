From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcursor-viewer: 0-unstable-2026-01-23 -> 0-unstable-2026-01-27
Date: Sat, 31 Jan 2026 04:11:46 +0000
Message-ID: <485551.patch.3a42f6227868@nixpkgs.nixlore.dev>
In-Reply-To: <485551@nixpkgs.nixlore.dev>
References: <485551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485551/commits/3a42f62278683f6cc70be837ff049a607588c1fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcursor-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xc/xcursor-viewer/package.nix b/pkgs/by-name/xc/xcursor-viewer/package.nix
index 0d4236da4139..c19863380f03 100644
--- a/pkgs/by-name/xc/xcursor-viewer/package.nix
+++ b/pkgs/by-name/xc/xcursor-viewer/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "xcursor-viewer";
-  version = "0-unstable-2026-01-23";
+  version = "0-unstable-2026-01-27";
 
   src = fetchFromGitHub {
     owner = "drizt";
     repo = "xcursor-viewer";
-    rev = "c7aad6c662eab1a0907489d44afbc84ea3aa8de6";
-    hash = "sha256-iHnWRcM6UYuhNykH4uiXFmVKnFUiyrLNKtjaAh6ilnw=";
+    rev = "f53e1d261458e84b0f76fb587af560841c413087";
+    hash = "sha256-fWkjcXmtU51AQOTK1nLx7Kw9kQtQhUz9EVtAAVX0WEg=";
   };
 
   nativeBuildInputs = [
