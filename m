From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geos: 3.14.1 -> 3.15.0
Date: Mon, 26 Oct 2026 07:17:58 +0000
Message-ID: <579108.patch.0e40ca4ce787@nixpkgs.nixlore.dev>
In-Reply-To: <579108@nixpkgs.nixlore.dev>
References: <579108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579108/commits/0e40ca4ce787ff7ad7ee6f1a7cb2fe274faeee90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geos/package.nix b/pkgs/by-name/ge/geos/package.nix
index 1526c189e481..ef94d6175177 100644
--- a/pkgs/by-name/ge/geos/package.nix
+++ b/pkgs/by-name/ge/geos/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "geos";
-  version = "3.14.1";
+  version = "3.15.0";
 
   src = fetchFromGitHub {
     owner = "libgeos";
     repo = "geos";
     tag = finalAttrs.version;
-    hash = "sha256-lOf14Qva/bbbiywbSE7GbkDQftjY0RudTOaqjllnsj4=";
+    hash = "sha256-vclG3r6DHH54SordAKpGYFnyC/WL55p8QiUcGunyXMo=";
   };
 
   nativeBuildInputs = [ cmake ];
