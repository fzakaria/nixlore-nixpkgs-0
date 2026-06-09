From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-acl: 0.0.1-unstable-2026-05-29 -> 0.0.1-unstable-2026-12-01
Date: Tue, 09 Jun 2026 08:35:26 +0000
Message-ID: <529827.patch.3468e0fa9f81@nixpkgs.nixlore.dev>
In-Reply-To: <529827@nixpkgs.nixlore.dev>
References: <529827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529827/commits/3468e0fa9f812c3b623c3cd4cf6238968034b2e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-acl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-acl/package.nix b/pkgs/by-name/uu/uutils-acl/package.nix
index c459a54536f1..45d50e27c5fc 100644
--- a/pkgs/by-name/uu/uutils-acl/package.nix
+++ b/pkgs/by-name/uu/uutils-acl/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-acl";
-  version = "0.0.1-unstable-2026-05-29";
+  version = "0.0.1-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "acl";
-    rev = "41b2a98f52d4a4d3e87f3debec506b259c296453";
-    hash = "sha256-42Eos2bIhA2DTvt9ZYlijtSk075iz/WJAhy5eBf4XAY=";
+    rev = "9c6b2707a4ba24f22f302cb365383680d804ade8";
+    hash = "sha256-D4yLxBdVxxCOnlgrJQVDowpLhkX/Zt4plPT0Q4mE0RA=";
   };
 
-  cargoHash = "sha256-7kzG0x5UQvF7MRu9tnrnJdhm4zYqrSfUa8mTrnfcIqs=";
+  cargoHash = "sha256-UE2ua0lSmasZ7jlugRa9JPDct/XHOh7yy5HQXePRwiU=";
 
   cargoBuildFlags = [ "--workspace" ];
 
