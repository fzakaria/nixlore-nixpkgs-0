From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newcomputermodern: 7.1.1 -> 8.1.1
Date: Wed, 22 Apr 2026 20:50:43 +0000
Message-ID: <512526.patch.2460ff879488@nixpkgs.nixlore.dev>
In-Reply-To: <512526@nixpkgs.nixlore.dev>
References: <512526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512526/commits/2460ff879488ba653fad822bc1723cbac2e9cfb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newcomputermodern/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/newcomputermodern/package.nix b/pkgs/by-name/ne/newcomputermodern/package.nix
index b7aaa298159e..0678805eb550 100644
--- a/pkgs/by-name/ne/newcomputermodern/package.nix
+++ b/pkgs/by-name/ne/newcomputermodern/package.nix
@@ -8,12 +8,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "newcomputermodern";
-  version = "7.1.1";
+  version = "8.1.1";
 
   src = fetchgit {
     url = "https://git.gnu.org.ua/newcm.git";
     rev = finalAttrs.version;
-    hash = "sha256-Nc4fynQAPiwXAsrrVFr1D20QAwY5Bl8tY1TKwVDE7sY=";
+    hash = "sha256-THlCamuYsLyYjM4IU1ORyXwovOhhiHdmu3q+r4GkMZE=";
   };
 
   nativeBuildInputs = [ fontforge ];
