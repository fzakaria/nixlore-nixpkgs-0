From: "83noit" <83noit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttdl: 4.25.1 -> 5.1.2
Date: Thu, 26 Mar 2026 22:54:33 +0000
Message-ID: <503877.patch.b4e8934bd045@nixpkgs.nixlore.dev>
In-Reply-To: <503877@nixpkgs.nixlore.dev>
References: <503877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503877/commits/b4e8934bd0458169a5bd2c0ae9e1fcc23d18ee1b
X-GitHub-Login: 83noit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttdl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttdl/package.nix b/pkgs/by-name/tt/ttdl/package.nix
index a4b70b2f9ba4..346de8809c0d 100644
--- a/pkgs/by-name/tt/ttdl/package.nix
+++ b/pkgs/by-name/tt/ttdl/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ttdl";
-  version = "4.25.1";
+  version = "5.1.2";
 
   src = fetchFromGitHub {
     owner = "VladimirMarkelov";
     repo = "ttdl";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-gDR9EQN1EorqELaWUk+0sFwa6FxjmdkCLXudnFRjs+U=";
+    sha256 = "sha256-5NHqgBYoYXF/UV/aX6ee0pOtR35BdDXmGt7g0sOrMCQ=";
   };
 
-  cargoHash = "sha256-+G2F5HGv57JqKJF6G1I7gLOrQSma9RUXdG4CVsdplaE=";
+  cargoHash = "sha256-yZb18Dis0iHT7fcVZ8+uevvJyPOwhf/UkyrV6QDAIuI=";
 
   meta = {
     description = "CLI tool to manage todo lists in todo.txt format";
