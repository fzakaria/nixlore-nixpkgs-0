From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo4j: 2026.10.2 -> 2026.11.0
Date: Fri, 11 Dec 2026 11:05:28 +0000
Message-ID: <600730.patch.3a89116fed50@nixpkgs.nixlore.dev>
In-Reply-To: <600730@nixpkgs.nixlore.dev>
References: <600730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600730/commits/3a89116fed50bf7a6e49ad3cab813abadfeac822
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211110528.2iWqOdMp444IgnYcqYdK7ekblWywiSq3iVHxyLHa2j0@z>

---
 pkgs/by-name/ne/neo4j/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
index c41b0875827e..31cbbb392ea9 100644
--- a/pkgs/by-name/ne/neo4j/package.nix
+++ b/pkgs/by-name/ne/neo4j/package.nix
@@ -15,11 +15,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "neo4j";
-  version = "2026.10.2";
+  version = "2026.11.0";
 
   src = fetchurl {
     url = "https://neo4j.com/artifact.php?name=neo4j-community-${finalAttrs.version}-unix.tar.gz";
-    hash = "sha256-/LzO6DIXX9i4c8p9gijb3ky1zOQ/kFODPMdRfcTdbzE=";
+    hash = "sha256-rZuo2qp0JY59fUHg3ILjiOkPgCgp7hxxIb/zcJFBiPs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
