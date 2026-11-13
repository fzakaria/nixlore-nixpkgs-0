From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] unicode-character-database: 17.0.0 -> 18.0.0
Date: Fri, 13 Nov 2026 12:35:20 +0000
Message-ID: <587654.patch.943bd18d243f@nixpkgs.nixlore.dev>
In-Reply-To: <587654@nixpkgs.nixlore.dev>
References: <587654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587654/commits/943bd18d243f7540da8038aba40acaff9e34e78d
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-character-database/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unicode-character-database/package.nix b/pkgs/by-name/un/unicode-character-database/package.nix
index 37bf8cac9c81..ea45a12d795f 100644
--- a/pkgs/by-name/un/unicode-character-database/package.nix
+++ b/pkgs/by-name/un/unicode-character-database/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "unicode-character-database";
-  version = "17.0.0";
+  version = "18.0.0";
 
   src = fetchurl {
     url = "https://www.unicode.org/Public/${finalAttrs.version}/ucd/UCD.zip";
-    sha256 = "sha256-IGbRkJsuqTkWzgktocDuSAjqPvhAfJS08U9bfrJj0o4=";
+    sha256 = "sha256-ez5VVRQGC5IpDRVPU2VcXrD6YrFusEwDQ0/3LRpmoNg=";
   };
   __structuredAttrs = true;
   strictDeps = true;
