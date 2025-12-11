From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2024.1.1-unstable-2025-11-06 -> 2024.1.1-unstable-2025-12-07
Date: Thu, 11 Dec 2025 03:28:38 +0000
Message-ID: <469803.patch.74827181987d@nixpkgs.nixlore.dev>
In-Reply-To: <469803@nixpkgs.nixlore.dev>
References: <469803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469803/commits/74827181987dd5f7e839967a657e0104f831feb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 3390f0d6d9d3..20f36938940b 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2024.1.1-unstable-2025-11-06";
+  version = "2024.1.1-unstable-2025-12-07";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "f7696e0b8515d53f0d0a7515cc27d3f80b3a5c28";
-    hash = "sha256-FhI6lem83STBWjFMlChy/hhletyBkVM3iUmJfAU91UE=";
+    rev = "c21375c5bbe2cb562cc3232ace8bcf068e70fedf";
+    hash = "sha256-KEdFMDic/C1JgDP0UYODi7FD3bxgj5h3OaWwp8rQp7E=";
   };
 
   aruco = callPackage ./aruco.nix { };
