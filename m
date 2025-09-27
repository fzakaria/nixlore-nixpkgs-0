From: "dmkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivan: 059 -> 059-unstable-2025-02-20
Date: Sat, 27 Sep 2025 23:27:38 +0000
Message-ID: <446792.patch.e6502ff7fcdc@nixpkgs.nixlore.dev>
In-Reply-To: <446792@nixpkgs.nixlore.dev>
References: <446792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446792/commits/e6502ff7fcdcf3e8420a1fab9032a9a07412255b
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivan/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/iv/ivan/package.nix b/pkgs/by-name/iv/ivan/package.nix
index e681b7dfb47b..46106beb314e 100644
--- a/pkgs/by-name/iv/ivan/package.nix
+++ b/pkgs/by-name/iv/ivan/package.nix
@@ -13,15 +13,14 @@
 }:
 
 stdenv.mkDerivation rec {
-
   pname = "ivan";
-  version = "059";
+  version = "059-unstable-2025-02-20";
 
   src = fetchFromGitHub {
     owner = "Attnam";
     repo = "ivan";
-    rev = "v${version}";
-    sha256 = "sha256-5Ijy28LLx1TGnZE6ZNQXPYfvW2KprF+91fKx2MzLEms=";
+    rev = "0000b8621bb767b594802e663686d3a1da2c5060";
+    hash = "sha256-vqrQozsNrqW4oqoJ4V5E15AsMEuHq+pyZz7EtiA5euE=";
   };
 
   nativeBuildInputs = [
