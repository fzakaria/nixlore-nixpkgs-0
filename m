From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttdl: 4.25.1 -> 5.1.2
Date: Fri, 20 Mar 2026 07:13:05 +0000
Message-ID: <501545.patch.7e0ba4045604@nixpkgs.nixlore.dev>
In-Reply-To: <501545@nixpkgs.nixlore.dev>
References: <501545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501545/commits/7e0ba4045604fc44ef9a773e378ef96e23e19f22
X-GitHub-Login: r-ryantm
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
