From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.mathcomp-finmap: 2.2.2 -> 2.2.3
Date: Sat, 28 Feb 2026 02:30:28 +0000
Message-ID: <495061.patch.536306473d08@nixpkgs.nixlore.dev>
In-Reply-To: <495061@nixpkgs.nixlore.dev>
References: <495061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495061/commits/536306473d08cb42db5e1d5281a119064c5484e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/mathcomp-finmap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/mathcomp-finmap/default.nix b/pkgs/development/rocq-modules/mathcomp-finmap/default.nix
index 5fd9b61f82e4..fe98aeb6fc8c 100644
--- a/pkgs/development/rocq-modules/mathcomp-finmap/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-finmap/default.nix
@@ -29,11 +29,11 @@ mkRocqDerivation {
     lib.switch
       [ rocq-core.rocq-version mathcomp-boot.version ]
       [
-        (case (range "9.0" "9.1") (range "2.3" "2.5") "2.2.2")
+        (case (range "9.0" "9.1") (range "2.3" "2.5") "2.2.3")
       ]
       null;
   release = {
-    "2.2.2".sha256 = "sha256-G5fSdx4MhOXtQ2H8lpyK5FuIbWAZNc7vRL3hcYmGA2o=";
+    "2.2.3".sha256 = "sha256-zqfMFEyD8RBJbElRjr8nGUx4JCAn5t5Jl0x+gbEuOTU=";
   };
 
   propagatedBuildInputs = [ mathcomp-boot ];
