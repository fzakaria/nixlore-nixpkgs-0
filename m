From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-converter: 0-unstable-2025-04-14 -> 0-unstable-2025-12-29
Date: Thu, 01 Jan 2026 11:24:03 +0000
Message-ID: <475860.patch.b7bd780d8a68@nixpkgs.nixlore.dev>
In-Reply-To: <475860@nixpkgs.nixlore.dev>
References: <475860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475860/commits/b7bd780d8a684bd47232fb4fd65160527b19c175
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-converter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-converter/package.nix b/pkgs/by-name/ni/nix-converter/package.nix
index 73345f86b63c..318e181fcac2 100644
--- a/pkgs/by-name/ni/nix-converter/package.nix
+++ b/pkgs/by-name/ni/nix-converter/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "nix-converter";
-  version = "0-unstable-2025-04-14";
+  version = "0-unstable-2025-12-29";
 
   src = fetchFromGitHub {
     owner = "theobori";
     repo = "nix-converter";
-    rev = "d06af43bf578f2650417600250e68782478ce98d";
-    hash = "sha256-/HEKbE1tLCGGu4xopky/02OWRt23UUTPKQCdi7ThCX8=";
+    rev = "6e5c00e94f078a1eea610e736e7e1fb8349b1ab5";
+    hash = "sha256-Pdw/vUgfEws+EOyFT9WK8SjZP6DCVJkWWJgI01+5+KI=";
   };
 
   vendorHash = "sha256-Ay1f9sk8RuJyOS7hl/lrscpxdlIgm9dMow/xTFoR+H4=";
