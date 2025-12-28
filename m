From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redo-sh: 4.0.6 -> 4.0.7
Date: Sun, 28 Dec 2025 09:56:33 +0000
Message-ID: <474765.patch.d6530f8baf36@nixpkgs.nixlore.dev>
In-Reply-To: <474765@nixpkgs.nixlore.dev>
References: <474765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474765/commits/d6530f8baf36ba27cab87d7cd65bace7efed994d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redo-sh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redo-sh/package.nix b/pkgs/by-name/re/redo-sh/package.nix
index 4d9471f6a175..0ee857ea57e5 100644
--- a/pkgs/by-name/re/redo-sh/package.nix
+++ b/pkgs/by-name/re/redo-sh/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "redo-sh";
-  version = "4.0.6";
+  version = "4.0.7";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20250225235353/http://news.dieweltistgarnichtso.net/bin/archives/redo-sh.tar.gz";
-    hash = "sha256-pDhCnMelCXK/Pp3jPXZog7HLBTgrsCvX4LAVapYvxl8=";
+    url = "https://web.archive.org/web/20251228095310/http://news.dieweltistgarnichtso.net/bin/archives/redo-sh.tar.gz";
+    hash = "sha256-h9C/8ti8TBRM66OLYOk+TotwmDCIZBRvJ0tJKdYAwaQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
