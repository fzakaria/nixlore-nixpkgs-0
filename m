From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avbroot: 3.39.1 -> 3.40.0
Date: Tue, 01 Dec 2026 06:36:19 +0000
Message-ID: <595968.patch.3b1c9bd38aa3@nixpkgs.nixlore.dev>
In-Reply-To: <595968@nixpkgs.nixlore.dev>
References: <595968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595968/commits/3b1c9bd38aa3f6a9065af17c44d83e4b2369ec77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avbroot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/avbroot/package.nix b/pkgs/by-name/av/avbroot/package.nix
index d164470ada70..2e31124f2bf6 100644
--- a/pkgs/by-name/av/avbroot/package.nix
+++ b/pkgs/by-name/av/avbroot/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "avbroot";
-  version = "3.39.1";
+  version = "3.40.0";
 
   src = fetchFromGitHub {
     owner = "chenxiaolong";
     repo = "avbroot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n4BI0GkUc8tF1nDO8NYtbi376wEHN08FNC7D/ew6D7w=";
+    hash = "sha256-zxyyEsCUNfHq9ylIepA6u3zx7U/yvLgC0BzkH+fCOT8=";
   };
 
-  cargoHash = "sha256-IfIzGfpH0xYLW3MpWoM91zQldL6M6YQnzh9zuOVsnIs=";
+  cargoHash = "sha256-B1tqXoHgp7qarTqNUOLcmF8hBDV9uJvrSxoLxdPxVow=";
 
   nativeBuildInputs = [
     pkg-config
