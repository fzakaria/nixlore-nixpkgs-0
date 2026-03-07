From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haylxon: 1.0.0 -> 1.1.0
Date: Sat, 07 Mar 2026 15:01:09 +0000
Message-ID: <497591.patch.101cfb64ddec@nixpkgs.nixlore.dev>
In-Reply-To: <497591@nixpkgs.nixlore.dev>
References: <497591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497591/commits/101cfb64ddecb0c6ef259d3c9982fa61a9282ced
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haylxon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/haylxon/package.nix b/pkgs/by-name/ha/haylxon/package.nix
index d194a5c63013..aed45fbd2bb4 100644
--- a/pkgs/by-name/ha/haylxon/package.nix
+++ b/pkgs/by-name/ha/haylxon/package.nix
@@ -6,15 +6,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "haylxon";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchCrate {
     inherit (finalAttrs) version;
     pname = "hxn";
-    hash = "sha256-zAqYaPtbXqC1YFzCL8EwE1HhuSqVl5lAfnAftwBvnoE=";
+    hash = "sha256-pNOMCltMIKLJ8dNDzVa7MShpAROzvqK65d37fj+VXLQ=";
   };
 
-  cargoHash = "sha256-cKYHC8qz81P4xtehGQIvNH/g/pa90IJQbKz0RM9tjws=";
+  cargoHash = "sha256-3muxqWOYCNXcV6WEcUwtmn2fKudU0vJtNegr8Nf6x50=";
 
   meta = {
     description = "Save screenshots of urls and webpages from terminal";
