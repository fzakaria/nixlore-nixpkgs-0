From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rizin: 0.8.2 -> 0.9.1
Date: Sun, 21 Jun 2026 13:21:28 +0000
Message-ID: <533914.patch.43df4f1f6ca6@nixpkgs.nixlore.dev>
In-Reply-To: <533914@nixpkgs.nixlore.dev>
References: <533914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533914/commits/43df4f1f6ca6dacf0c1c59e6498ebd181713f284
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rizin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rizin/package.nix b/pkgs/by-name/ri/rizin/package.nix
index d53e1b5870ac..2bc342bac56b 100644
--- a/pkgs/by-name/ri/rizin/package.nix
+++ b/pkgs/by-name/ri/rizin/package.nix
@@ -30,11 +30,11 @@
 let
   rizin = stdenv.mkDerivation rec {
     pname = "rizin";
-    version = "0.8.2";
+    version = "0.9.1";
 
     src = fetchurl {
       url = "https://github.com/rizinorg/rizin/releases/download/v${version}/rizin-src-v${version}.tar.xz";
-      hash = "sha256-FjDKUrroby/zfrIgaZ/IL5UbWxgIDt+j9Q3TalJsLZU=";
+      hash = "sha256-esHNfaynr92nQuFUeLH3R/wfgT5Jb+5xg50eEJ5UPco=";
     };
 
     mesonFlags = [
