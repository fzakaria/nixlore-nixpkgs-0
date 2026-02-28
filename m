From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeciv: 3.2.2 -> 3.2.5
Date: Sat, 28 Feb 2026 12:56:32 +0000
Message-ID: <495191.patch.ed99b569cdda@nixpkgs.nixlore.dev>
In-Reply-To: <495191@nixpkgs.nixlore.dev>
References: <495191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495191/commits/ed99b569cdda44a177814191a3b2064abe6dcf20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeciv/package.nix b/pkgs/by-name/fr/freeciv/package.nix
index 709984a0d9e4..f45d6de79351 100644
--- a/pkgs/by-name/fr/freeciv/package.nix
+++ b/pkgs/by-name/fr/freeciv/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeciv";
-  version = "3.2.2";
+  version = "3.2.5";
 
   src = fetchFromGitHub {
     owner = "freeciv";
     repo = "freeciv";
     tag = "R${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-jZLCF0ap1MmLjZHwHsHQKQqHNTaAvUFJm0BdYAgkQyA=";
+    hash = "sha256-V1EWsKdJjeo63cz9udCcKoBBAb/nEkwFXtaUPvm0R98=";
   };
 
   postPatch = ''
