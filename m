From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anda: 0.8.14 -> 0.8.17
Date: Mon, 23 Nov 2026 14:31:27 +0000
Message-ID: <592145.patch.ca838a990eb9@nixpkgs.nixlore.dev>
In-Reply-To: <592145@nixpkgs.nixlore.dev>
References: <592145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592145/commits/ca838a990eb96c5b385ac73c9c2ff28dd83c3708
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anda/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anda/package.nix b/pkgs/by-name/an/anda/package.nix
index 24e6e23ebe1d..eec034fb94d6 100644
--- a/pkgs/by-name/an/anda/package.nix
+++ b/pkgs/by-name/an/anda/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "anda";
-  version = "0.8.14";
+  version = "0.8.17";
 
   src = fetchFromGitHub {
     owner = "FyraLabs";
     repo = "anda";
     tag = finalAttrs.version;
-    hash = "sha256-bha3bZcweA6ciUtazKsYkXXiG5LOagqJ2no9xYWK+A4=";
+    hash = "sha256-2Wo9ENTj65AVRSKJ5M7cs5TVK0NvLwra9L+AapnS/uM=";
   };
 
-  cargoHash = "sha256-oha0Tlv968N8qDv/kSxO2N+SKXgCInvI4kMrCaprBFw=";
+  cargoHash = "sha256-r15Qs6pNoEG2jBw+UOqhXKnnbbAA2ST1b5ju8RY9GWY=";
 
   __structuredAttrs = true;
 
