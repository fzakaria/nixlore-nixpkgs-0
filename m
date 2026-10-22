From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulldown-cmark: 0.13.4 -> 0.13.5
Date: Thu, 22 Oct 2026 00:31:39 +0000
Message-ID: <577139.patch.7bb532fd7f56@nixpkgs.nixlore.dev>
In-Reply-To: <577139@nixpkgs.nixlore.dev>
References: <577139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577139/commits/7bb532fd7f5636197b777a4d3189a21a87c11db8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulldown-cmark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulldown-cmark/package.nix b/pkgs/by-name/pu/pulldown-cmark/package.nix
index 40e8e0e6ca58..8b03f1ef75d8 100644
--- a/pkgs/by-name/pu/pulldown-cmark/package.nix
+++ b/pkgs/by-name/pu/pulldown-cmark/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pulldown-cmark";
-  version = "0.13.4";
+  version = "0.13.5";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-XMKUFbPsYhYIxMxEvUJT38Jr03lzy9afRqe6tIj9lls=";
+    hash = "sha256-5f+pTBy3cEhBdjiGtGNs81ihlA4hsVFS7NAZ2IWcWJI=";
   };
 
-  cargoHash = "sha256-JgGvRSUE6UXf0pSl6x6SC7gGgTEoq2E3t0tPrueuIEE=";
+  cargoHash = "sha256-8FwKg2iJ9Mix4+WiFPdRIbDIbTG/VVIq9bz8XOdMIq4=";
 
   meta = {
     description = "Pull parser for CommonMark written in Rust";
