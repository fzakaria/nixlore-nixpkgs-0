From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pciutils: 3.14.0 -> 3.15.0
Date: Wed, 08 Apr 2026 21:44:00 +0000
Message-ID: <508079.patch.850edd4d5870@nixpkgs.nixlore.dev>
In-Reply-To: <508079@nixpkgs.nixlore.dev>
References: <508079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508079/commits/850edd4d5870de1b4b74b7086d144e132156628a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/pciutils/pciutils/compare/v3.14.0...v3.15.0
---
 pkgs/by-name/pc/pciutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pciutils/package.nix b/pkgs/by-name/pc/pciutils/package.nix
index 24363a4c5de0..677de775ef95 100644
--- a/pkgs/by-name/pc/pciutils/package.nix
+++ b/pkgs/by-name/pc/pciutils/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pciutils";
-  version = "3.14.0"; # with release-date database
+  version = "3.15.0"; # with release-date database
 
   src = fetchFromGitHub {
     owner = "pciutils";
     repo = "pciutils";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8wSvu8BGzETD1RfwL6/DfSCZcmuj1I+zNH033f48qNQ=";
+    hash = "sha256-fPtOhUz8Hlo0ajCZbNOwT4fiuL8HlFQ7NGk+nQpmKZM=";
   };
 
   nativeBuildInputs = [ pkg-config ];
