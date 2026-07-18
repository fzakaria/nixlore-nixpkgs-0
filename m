From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rizin: 0.8.2 -> 0.9.1
Date: Sat, 18 Jul 2026 16:45:08 +0000
Message-ID: <543269.patch.fb116dffd4b5@nixpkgs.nixlore.dev>
In-Reply-To: <543269@nixpkgs.nixlore.dev>
References: <543269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543269/commits/fb116dffd4b5bbfa04c570f51912798c15408806
X-GitHub-Login: samiser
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
