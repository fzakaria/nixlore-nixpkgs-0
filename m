From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zesarux: unstable-2023-10-31 -> 12.1
Date: Mon, 09 Feb 2026 04:49:49 +0000
Message-ID: <488593.patch.b39b4987900b@nixpkgs.nixlore.dev>
In-Reply-To: <488593@nixpkgs.nixlore.dev>
References: <488593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488593/commits/b39b4987900bebf7b110c6f4c59231e75d27ec14
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zesarux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zesarux/package.nix b/pkgs/by-name/ze/zesarux/package.nix
index 26d3f11b30f0..6e6a5ae89837 100644
--- a/pkgs/by-name/ze/zesarux/package.nix
+++ b/pkgs/by-name/ze/zesarux/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zesarux";
-  version = "unstable-2023-10-31";
+  version = "12.1";
 
   src = fetchFromGitHub {
     owner = "chernandezba";
     repo = "zesarux";
-    rev = "02e734b088c3b880b2d260a9812404f029dfc92a";
-    hash = "sha256-1PWFpUNekDKyCUNuV/cNUZ7hWGZBMu0nxswD6pap8pg=";
+    tag = "ZEsarUX-${finalAttrs.version}";
+    hash = "sha256-899+n55+Sa+TqnQBH/kyhEIcIr/4pGZ3ekWgXb9NVOo=";
   };
 
   nativeBuildInputs = [
