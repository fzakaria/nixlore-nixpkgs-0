From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfive: 0-unstable-2025-11-12 -> 0-unstable-2026-10-16
Date: Sun, 25 Oct 2026 03:58:10 +0000
Message-ID: <578619.patch.b6005095b4f5@nixpkgs.nixlore.dev>
In-Reply-To: <578619@nixpkgs.nixlore.dev>
References: <578619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578619/commits/b6005095b4f57930ffee0b3acd49404c93e4138a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libfive/package.nix b/pkgs/by-name/li/libfive/package.nix
index f1be6675711b..85126650fd95 100644
--- a/pkgs/by-name/li/libfive/package.nix
+++ b/pkgs/by-name/li/libfive/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation {
   pname = "libfive";
-  version = "0-unstable-2025-11-12";
+  version = "0-unstable-2026-10-16";
 
   src = fetchFromGitHub {
     owner = "libfive";
     repo = "libfive";
-    rev = "c9e97343e0af998cd1696e85583eccba95532b96";
-    hash = "sha256-36ahkIkSpUU3NF7cM6JqV55b6J6/ApD3DxRVqBKciY4=";
+    rev = "918387a9220dbac2f7ab32fb35e274c6794439cf";
+    hash = "sha256-3dQSbY/tvQpaJXCtC7cAGBP0nxW0RrVqDH75ZSEsvTY=";
   };
 
   nativeBuildInputs = [
