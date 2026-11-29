From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5: 2.2.0-unstable-2026-11-04 -> 2.3.0
Date: Sun, 29 Nov 2026 19:16:53 +0000
Message-ID: <595178.patch.8b09e670ec83@nixpkgs.nixlore.dev>
In-Reply-To: <595178@nixpkgs.nixlore.dev>
References: <595178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595178/commits/8b09e670ec83f4a73d2426ab1cb2bf5970caf78d
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index 0179d3694556..70e4c80b5d6d 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -53,7 +53,7 @@ let
   enableStatic = stdenv.hostPlatform.isStatic;
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.2.0-unstable-2026-11-04";
+  version = "2.3.0";
   pname =
     "hdf5"
     + lib.optionalString cppSupport "-cpp"
@@ -64,8 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "HDFGroup";
     repo = "hdf5";
-    rev = "3447b0b751c346c14098a2d72d2f2aec38c8b8a0";
-    hash = "sha256-JwEfwMn4CmLPI/4T41U4h4FaFMegYOcZwb2MU4klCQ8=";
+    rev = finalAttrs.version;
+    hash = "sha256-0G5TOs20FxaoTsbZ/KMLp/T/b4f771j3QQmysjHZjtI=";
   };
 
   __structuredAttrs = true;
