From: "Benoit Brard" <32198131+83noit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ttdl: 4.25.1 -> 6.0.0
Date: Sat, 28 Mar 2026 13:22:57 +0000
Message-ID: <504369.patch.e5d27c1b2be0@nixpkgs.nixlore.dev>
In-Reply-To: <504369@nixpkgs.nixlore.dev>
References: <504369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504369/commits/e5d27c1b2be0165d6c7ce83ffd652c18f382c590
X-GitHub-Login: 83noit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttdl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttdl/package.nix b/pkgs/by-name/tt/ttdl/package.nix
index a4b70b2f9ba4..1d2df7b72ff7 100644
--- a/pkgs/by-name/tt/ttdl/package.nix
+++ b/pkgs/by-name/tt/ttdl/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ttdl";
-  version = "4.25.1";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "VladimirMarkelov";
     repo = "ttdl";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-gDR9EQN1EorqELaWUk+0sFwa6FxjmdkCLXudnFRjs+U=";
+    sha256 = "sha256-/G8JHqlX6odUnNK8n/NWW843MltBEdiOSeQSzesCJ6Q=";
   };
 
-  cargoHash = "sha256-+G2F5HGv57JqKJF6G1I7gLOrQSma9RUXdG4CVsdplaE=";
+  cargoHash = "sha256-WBbHllQxiePIiMKaOuoB1Htt1im0doZb20hvgIFxAZc=";
 
   meta = {
     description = "CLI tool to manage todo lists in todo.txt format";
