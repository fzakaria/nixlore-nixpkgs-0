From: "Liam Gilligan" <liamdgilligan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jextract: unstable-2025-05-08 -> 0-unstable-2025-11-12
Date: Mon, 01 Jun 2026 02:33:15 +0000
Message-ID: <526580.patch.71deca71245a@nixpkgs.nixlore.dev>
In-Reply-To: <526580@nixpkgs.nixlore.dev>
References: <526580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526580/commits/71deca71245abc60338c2d02e0f82bd4a6bf4300
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b75800b8d123cf0232a2b1659de75f3f885e71c)
---
 pkgs/by-name/je/jextract/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jextract/package.nix b/pkgs/by-name/je/jextract/package.nix
index 49eeb4063551..109d3ebb3b14 100644
--- a/pkgs/by-name/je/jextract/package.nix
+++ b/pkgs/by-name/je/jextract/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "jextract";
-  version = "unstable-2025-05-08";
+  version = "0-unstable-2025-11-12";
 
   src = fetchFromGitHub {
     owner = "openjdk";
     repo = "jextract";
-    rev = "ab6b30fd189e33a52d366846202f2e9b9b280142";
-    hash = "sha256-cFXQo/DpjOuuW+HCP2G9HiOqdgVmmyPd3IXCB9X+w6M=";
+    rev = "91fc954c46fac907cae6cd1417d835208c9df150";
+    hash = "sha256-RAK7A0BCFaYe/q1nCdvXk091bhSj9DKxg2uQfABk4eo=";
   };
 
   nativeBuildInputs = [
