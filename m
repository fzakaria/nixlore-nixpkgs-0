From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcevcdec: 4.3.0 -> 4.3.1
Date: Wed, 04 Nov 2026 18:13:23 +0000
Message-ID: <583267.patch.fe11b67043ae@nixpkgs.nixlore.dev>
In-Reply-To: <583267@nixpkgs.nixlore.dev>
References: <583267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583267/commits/fe11b67043ae06f1b08c55dac2f2bca85b9a9f97
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcevcdec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
index 6fdfd5d03703..5ce2251acea5 100644
--- a/pkgs/by-name/lc/lcevcdec/package.nix
+++ b/pkgs/by-name/lc/lcevcdec/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lcevcdec";
-  version = "4.3.0";
+  version = "4.3.1";
 
   outputs = [
     "out"
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "v-novaltd";
     repo = "LCEVCdec";
     tag = finalAttrs.version;
-    hash = "sha256-Cw0s2XIPHNpUzprX2i1YO1+YlVZeKtnWmjaa/HdibVM=";
+    hash = "sha256-1Noz5uu14qA58QsGvbhck4h083PrNY5ElBnNS50weZU=";
   };
 
   postPatch = ''
