From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bvi: 1.4.2 -> 1.5.0
Date: Mon, 28 Jul 2025 00:40:59 +0000
Message-ID: <428956.patch.6e62d39edc04@nixpkgs.nixlore.dev>
In-Reply-To: <428956@nixpkgs.nixlore.dev>
References: <428956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428956/commits/6e62d39edc04adaa79f9c1bc4bd38a955862e768
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bv/bvi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bv/bvi/package.nix b/pkgs/by-name/bv/bvi/package.nix
index 91b480c9f836..998701b916e6 100644
--- a/pkgs/by-name/bv/bvi/package.nix
+++ b/pkgs/by-name/bv/bvi/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bvi";
-  version = "1.4.2";
+  version = "1.5.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/bvi/${pname}-${version}.src.tar.gz";
-    sha256 = "sha256-S7oWwrSWljqbk5M2wKvMjUiGZEkggK5DqG2hjPTOlPI=";
+    sha256 = "sha256-ZUBxaho7K5cRY1EI2hSya66kiIgdSmghIcC927prdMs=";
   };
 
   buildInputs = [ ncurses ];
