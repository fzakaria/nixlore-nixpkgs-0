From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n2: 0-unstable-2025-03-14 -> 0-unstable-2025-11-10
Date: Fri, 28 Nov 2025 17:23:55 +0000
Message-ID: <465999.patch.31a46a3c40b7@nixpkgs.nixlore.dev>
In-Reply-To: <465999@nixpkgs.nixlore.dev>
References: <465999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465999/commits/31a46a3c40b7fff8e779b2120d5211ae5c29a7d0
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n2/n2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n2/n2/package.nix b/pkgs/by-name/n2/n2/package.nix
index 84ba6fb1c364..cd15532ae21a 100644
--- a/pkgs/by-name/n2/n2/package.nix
+++ b/pkgs/by-name/n2/n2/package.nix
@@ -6,13 +6,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "n2";
-  version = "0-unstable-2025-03-14";
+  version = "0-unstable-2025-11-10";
 
   src = fetchFromGitHub {
     owner = "evmar";
     repo = "n2";
-    rev = "d67d508c389ac2e6961c6f84cd668f05ec7dc7b7";
-    hash = "sha256-eWcN/iK/ToufABi4+hIyWetp2I94Vy4INHb4r6fw+TY=";
+    rev = "b1fead52ccda0c497d816696f23f4099c3e8ec1f";
+    hash = "sha256-9nS/0QrdKeR8uzcKVu8T5pNp/FX5fGmOM/BRLChTR20=";
   };
 
   cargoHash = "sha256-LTgAaTQXW0XEbe+WS47pqSb+eU7FqjdTSO2++C3J5aM=";
