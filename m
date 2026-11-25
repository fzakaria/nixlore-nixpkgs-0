From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coursier: 2.1.26 -> 2.1.27
Date: Wed, 25 Nov 2026 00:32:01 +0000
Message-ID: <592751.patch.e202b8be0576@nixpkgs.nixlore.dev>
In-Reply-To: <592751@nixpkgs.nixlore.dev>
References: <592751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592751/commits/e202b8be05763177435848064d760114a681bc96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coursier/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coursier/package.nix b/pkgs/by-name/co/coursier/package.nix
index dcd5429f76f4..ff79d780514f 100644
--- a/pkgs/by-name/co/coursier/package.nix
+++ b/pkgs/by-name/co/coursier/package.nix
@@ -21,11 +21,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "coursier";
-  version = "2.1.26";
+  version = "2.1.27";
 
   src = fetchurl {
     url = "https://github.com/coursier/coursier/releases/download/v${version}/coursier";
-    hash = "sha256-6ww1N5529EQE93erCiM1ylMm9rdyG4zfqHPoe9n0rAw=";
+    hash = "sha256-PKJGx03UYiXMnB5wigalBSmqC1VM1b/5MyS/Xm/gZaY=";
   };
 
   dontUnpack = true;
