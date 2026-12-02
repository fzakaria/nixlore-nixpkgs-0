From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treemd: 0.11.0 -> 0.12.0
Date: Wed, 02 Dec 2026 01:17:09 +0000
Message-ID: <596366.patch.91f7f80e09a1@nixpkgs.nixlore.dev>
In-Reply-To: <596366@nixpkgs.nixlore.dev>
References: <596366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596366/commits/91f7f80e09a1a1e8d66e4d3ced9630637b9bf58b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treemd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/treemd/package.nix b/pkgs/by-name/tr/treemd/package.nix
index a6394941496b..88620fb0573a 100644
--- a/pkgs/by-name/tr/treemd/package.nix
+++ b/pkgs/by-name/tr/treemd/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "treemd";
-  version = "0.11.0";
+  version = "0.12.0";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Epistates";
     repo = "treemd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-55HsSUYOmnxIoPCZ9hLMg3Tb9ywEnyxzMNjXMg8B4ZQ=";
+    hash = "sha256-hieizkXLw+IiOFDhS6p+NMATWdEH6nVgTaPDqn1pmYA=";
   };
 
-  cargoHash = "sha256-RW/a4j+sZ4r1RZCJty+IPUPSs4khQuTVrkZ+cWS1hvo=";
+  cargoHash = "sha256-R62g2wIXjgcaI03V1WELVX6Qx+47dIo/7/d3JnKyn20=";
 
   nativeBuildInputs = [ pkg-config ];
 
