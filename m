From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protox: 0.9.1 -> 0.10.0
Date: Wed, 07 Oct 2026 23:13:16 +0000
Message-ID: <571533.patch.3a010a8da17e@nixpkgs.nixlore.dev>
In-Reply-To: <571533@nixpkgs.nixlore.dev>
References: <571533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571533/commits/3a010a8da17e50fb8903324de75e8e1bb356e149
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protox/package.nix b/pkgs/by-name/pr/protox/package.nix
index 2621e20aa2ab..85d9a3a22ec4 100644
--- a/pkgs/by-name/pr/protox/package.nix
+++ b/pkgs/by-name/pr/protox/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "protox";
-  version = "0.9.1";
+  version = "0.10.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-3Bh+VDSsol2Pz3UVDSxx8KNJbzKParU/OoNcSNgVTJM=";
+    hash = "sha256-BQogOPwxCJUBnOGODPmP6fDyRSt5mKAxibsVeXMg7qU=";
   };
 
-  cargoHash = "sha256-Xcvl8c99M34sNd1R52M9eE2hh4lnbKL7vRHorlcJGss=";
+  cargoHash = "sha256-g+1k9ShdYGPoTmnR0JQoMBvL7eFW15R/BlMOFmftkWg=";
 
   buildFeatures = [ "bin" ];
 
