From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarts: 0.1.16-unstable -> 0.1.24
Date: Thu, 30 Oct 2025 17:57:29 +0000
Message-ID: <457050.patch.59e76717eaa3@nixpkgs.nixlore.dev>
In-Reply-To: <457050@nixpkgs.nixlore.dev>
References: <457050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457050/commits/59e76717eaa398d4c1dc44def16cdde2fd91049a
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tarts/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/tarts/package.nix b/pkgs/by-name/ta/tarts/package.nix
index e6c8cbb5051b..9f75ec1f69ec 100644
--- a/pkgs/by-name/ta/tarts/package.nix
+++ b/pkgs/by-name/ta/tarts/package.nix
@@ -3,18 +3,18 @@
   rustPlatform,
   fetchFromGitHub,
 }:
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tarts";
-  version = "0.1.16-unstable-2025-05-04";
+  version = "0.1.24";
 
   src = fetchFromGitHub {
     owner = "oiwn";
     repo = "tarts";
-    rev = "8560a63dda8e5ffd5fdd96a1f7687f8f12d36022";
-    hash = "sha256-d06FL0khcI2LUMbrUo3tmQn97pNFIVefPWlxWFSUJ+E=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-whkDHgxrHkmYX6hji+z8mc964lQxllaidV8clJhvDqw=";
   };
 
-  cargoHash = "sha256-DLIBVl7CzhEYjAnkJmLHSlUoXCNos8YPHfSz9rs99/8=";
+  cargoHash = "sha256-IZyjwbx7V0kPkmD9r8qrqp4nrJg8g6tepw5bvWlLZBE=";
 
   meta = {
     description = "Screen saves and visual effects for your terminal";
@@ -23,4 +23,4 @@ rustPlatform.buildRustPackage {
     maintainers = [ lib.maintainers.awwpotato ];
     mainProgram = "tarts";
   };
-}
+})
