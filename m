From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulldown-cmark: 0.13.5 -> 0.13.6
Date: Tue, 03 Nov 2026 09:33:33 +0000
Message-ID: <582605.patch.1e88fb4368ff@nixpkgs.nixlore.dev>
In-Reply-To: <582605@nixpkgs.nixlore.dev>
References: <582605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582605/commits/1e88fb4368ffe76d99689e5d9a3f40cbf24f005b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulldown-cmark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulldown-cmark/package.nix b/pkgs/by-name/pu/pulldown-cmark/package.nix
index 8b03f1ef75d8..69efdbe8b3ee 100644
--- a/pkgs/by-name/pu/pulldown-cmark/package.nix
+++ b/pkgs/by-name/pu/pulldown-cmark/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pulldown-cmark";
-  version = "0.13.5";
+  version = "0.13.6";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-5f+pTBy3cEhBdjiGtGNs81ihlA4hsVFS7NAZ2IWcWJI=";
+    hash = "sha256-PMvBSB/pciexKWbZAZt/Nu7mBOhuPdNeyDTp1OEc3+E=";
   };
 
-  cargoHash = "sha256-8FwKg2iJ9Mix4+WiFPdRIbDIbTG/VVIq9bz8XOdMIq4=";
+  cargoHash = "sha256-WqwSTZWKwIqu1HSlplG1rMe5oup+ZkENmYhluibwujs=";
 
   meta = {
     description = "Pull parser for CommonMark written in Rust";
