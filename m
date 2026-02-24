From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cmarkit: 0.3.0 -> 0.4.0
Date: Tue, 24 Feb 2026 22:20:30 +0000
Message-ID: <493811.patch.8d212972bfbd@nixpkgs.nixlore.dev>
In-Reply-To: <493811@nixpkgs.nixlore.dev>
References: <493811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493811/commits/8d212972bfbdbbe9515d804a53990af7429ed99a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cmarkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cmarkit/default.nix b/pkgs/development/ocaml-modules/cmarkit/default.nix
index af8263e2b2e1..dc86c36ff05b 100644
--- a/pkgs/development/ocaml-modules/cmarkit/default.nix
+++ b/pkgs/development/ocaml-modules/cmarkit/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "cmarkit";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchurl {
     url = "https://erratique.ch/software/cmarkit/releases/cmarkit-${version}.tbz";
-    hash = "sha256-RouM5iU7VeTT0+4yhBgdEmxROeP/X31iqDjd1VI7z5c=";
+    hash = "sha256-15C1aYXp5JBXUeb1KatPXphs/iBHXSiZ2tgO8FVf/jc=";
   };
 
   nativeBuildInputs = [
