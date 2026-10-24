From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clink: 2024.12.07-unstable-2026-09-11 -> 2024.12.07-unstable-2026-10-18
Date: Sat, 24 Oct 2026 12:49:11 +0000
Message-ID: <578309.patch.48da605cc16d@nixpkgs.nixlore.dev>
In-Reply-To: <578309@nixpkgs.nixlore.dev>
References: <578309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578309/commits/48da605cc16d01226c6529147df55d22c1e7abff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clink/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clink/package.nix b/pkgs/by-name/cl/clink/package.nix
index aa1b3564a605..8e7d54a6dca8 100644
--- a/pkgs/by-name/cl/clink/package.nix
+++ b/pkgs/by-name/cl/clink/package.nix
@@ -17,15 +17,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clink";
-  version = "2024.12.07-unstable-2026-09-11";
+  version = "2024.12.07-unstable-2026-10-18";
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Smattr";
     repo = "clink";
-    rev = "ad530fffe3f65df8c464f697d205c9c28d996cae";
-    hash = "sha256-QEVDgByQV26ershttx0gDMqkssKKPLcyI6oRAHGBFQ4=";
+    rev = "97ca7d205e4c470bf6676ac2ab464536ab022fd6";
+    hash = "sha256-OAbCD1g4xbeaf+EOisz+BVp8kwLEiGl/3egeRKtJBNo=";
     fetchSubmodules = true;
   };
 
