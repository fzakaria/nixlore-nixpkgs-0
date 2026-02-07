From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collector: 0-unstable-2024-11-11 -> 0-unstable-2026-02-04
Date: Sat, 07 Feb 2026 18:08:09 +0000
Message-ID: <488041.patch.1a6cfe32e317@nixpkgs.nixlore.dev>
In-Reply-To: <488041@nixpkgs.nixlore.dev>
References: <488041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488041/commits/1a6cfe32e3170022864619a88a593b4162265e09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/collector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/collector/package.nix b/pkgs/by-name/co/collector/package.nix
index 27279ab40c8b..3c34cb813562 100644
--- a/pkgs/by-name/co/collector/package.nix
+++ b/pkgs/by-name/co/collector/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "collector";
-  version = "0-unstable-2024-11-11";
+  version = "0-unstable-2026-02-04";
 
   src = fetchFromGitHub {
     owner = "mijorus";
     repo = "collector";
-    rev = "54cf58e79066284e6c62fdabca2a4b444131ee09";
-    hash = "sha256-V+FMpmI4vcqfBwgxnSxRm1RJ8If19yvSKAqrf+mI604=";
+    rev = "c5d0f547f6eb31f1f17490cf412d9bcaf7c30d43";
+    hash = "sha256-ow228VINpSlIv1fVc/YqD7ZT84hNCOFFG0FAXQVDtRs=";
   };
 
   nativeBuildInputs = [
