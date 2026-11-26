From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pairdrop: 1.11.2 -> 1.11.3
Date: Thu, 26 Nov 2026 23:52:06 +0000
Message-ID: <593911.patch.99fd0ccdf9e7@nixpkgs.nixlore.dev>
In-Reply-To: <593911@nixpkgs.nixlore.dev>
References: <593911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593911/commits/99fd0ccdf9e73769447606f57113302a94a55970
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f93bc07a4f5884cd48432395ccc475feb677d7c3)
---
 pkgs/by-name/pa/pairdrop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pairdrop/package.nix b/pkgs/by-name/pa/pairdrop/package.nix
index 2a5e0150cfb0..ff976b7b1504 100644
--- a/pkgs/by-name/pa/pairdrop/package.nix
+++ b/pkgs/by-name/pa/pairdrop/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "pairdrop";
-  version = "1.11.2";
+  version = "1.11.3";
 
   src = fetchFromGitHub {
     owner = "schlagmichdoch";
     repo = "PairDrop";
     rev = "v${version}";
-    hash = "sha256-LvrBIdBjb4M2LidEJVCdK2uYydsJY+Cr5eXdfbS46dk=";
+    hash = "sha256-U8Bc1rTw7sBZvnvfUhDr60ZmfdBiDQhhzrTTZo6XLqU=";
   };
 
-  npmDepsHash = "sha256-Ovi5RzWPCVk6LkZ33Anb8abkyu+IrEaCXE/etBgsHYU=";
+  npmDepsHash = "sha256-3tjTU0MqxC0wMHoavbOckoF432LSvMhQI92oXszfu0Y=";
 
   dontNpmBuild = true;
 
