From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-goblins: 0.15.1 -> 0.16.0
Date: Thu, 07 Aug 2025 15:34:44 +0000
Message-ID: <431781.patch.a11c8aa7b5e1@nixpkgs.nixlore.dev>
In-Reply-To: <431781@nixpkgs.nixlore.dev>
References: <431781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431781/commits/a11c8aa7b5e11539888e75a0fa7f8701601a6c6f
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-goblins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-goblins/package.nix b/pkgs/by-name/gu/guile-goblins/package.nix
index 0238e33fe031..972be147b618 100644
--- a/pkgs/by-name/gu/guile-goblins/package.nix
+++ b/pkgs/by-name/gu/guile-goblins/package.nix
@@ -12,11 +12,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "guile-goblins";
-  version = "0.15.1";
+  version = "0.16.0";
 
   src = fetchurl {
     url = "https://spritely.institute/files/releases/guile-goblins/guile-goblins-${version}.tar.gz";
-    hash = "sha256-2oPS6Ar0ee7BQBtjvhJCCQYXK2TLIiADiCwnDaHPGBc=";
+    hash = "sha256-iB06T8dehivEq9N+IYcoEnFanLzPl48GN5ftkiTsdHA=";
   };
 
   strictDeps = true;
