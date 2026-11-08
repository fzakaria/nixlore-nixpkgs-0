From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo4j: 2026.10.1 -> 2026.10.2
Date: Sun, 08 Nov 2026 06:21:39 +0000
Message-ID: <584841.patch.e16c5f0a74d2@nixpkgs.nixlore.dev>
In-Reply-To: <584841@nixpkgs.nixlore.dev>
References: <584841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584841/commits/e16c5f0a74d2580697f58cca660346478f6ec347
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neo4j/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
index e1ea4d90d0f2..c41b0875827e 100644
--- a/pkgs/by-name/ne/neo4j/package.nix
+++ b/pkgs/by-name/ne/neo4j/package.nix
@@ -15,11 +15,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "neo4j";
-  version = "2026.10.1";
+  version = "2026.10.2";
 
   src = fetchurl {
     url = "https://neo4j.com/artifact.php?name=neo4j-community-${finalAttrs.version}-unix.tar.gz";
-    hash = "sha256-r89JhtR9E92QhCfTAdWpJ4sux9YVoSu0DiIIfH4TPng=";
+    hash = "sha256-/LzO6DIXX9i4c8p9gijb3ky1zOQ/kFODPMdRfcTdbzE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
