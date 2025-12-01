From: "hakan-demirli" <ehdemirli@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veridian: 0-unstable-2024-12-25 -> 0-unstable-2025-12-01
Date: Mon, 01 Dec 2025 13:56:47 +0000
Message-ID: <466822.patch.bd3a48e3b232@nixpkgs.nixlore.dev>
In-Reply-To: <466822@nixpkgs.nixlore.dev>
References: <466822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466822/commits/bd3a48e3b2321eeb46192318075f4bd9d6bf9eb4
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veridian/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/veridian/package.nix b/pkgs/by-name/ve/veridian/package.nix
index 85cdc66221fa..4ec243a668ce 100644
--- a/pkgs/by-name/ve/veridian/package.nix
+++ b/pkgs/by-name/ve/veridian/package.nix
@@ -18,13 +18,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "veridian";
-  version = "0-unstable-2024-12-25";
+  version = "0-unstable-2025-12-01";
 
   src = fetchFromGitHub {
     owner = "vivekmalneedi";
     repo = "veridian";
-    rev = "d094c9d2fa9745b2c4430eef052478c64d5dd3b6";
-    hash = "sha256-3KjUunXTqdesvgDSeQMoXL0LRGsGQXZJGDt+xLWGovM=";
+    rev = "0c5776a4a4e08fd00b90d91ad3cd2ec10315d2bd";
+    hash = "sha256-TQ1qyKQesk0eOArhvfGxOHtIwpyM7iUOgNI1VA1riPE=";
   };
 
   cargoHash = "sha256-qJQD9HjSrrHdppbLNgLnXCycgzbmPePydZve3A8zGtU=";
