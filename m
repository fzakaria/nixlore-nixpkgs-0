From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo4j: 2026.09.0 -> 2026.10.1
Date: Tue, 27 Oct 2026 12:26:22 +0000
Message-ID: <579640.patch.06d1be4bc1b1@nixpkgs.nixlore.dev>
In-Reply-To: <579640@nixpkgs.nixlore.dev>
References: <579640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579640/commits/06d1be4bc1b14732f57aca44a36df59caa1be437
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neo4j/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
index d0dcd3477414..e1ea4d90d0f2 100644
--- a/pkgs/by-name/ne/neo4j/package.nix
+++ b/pkgs/by-name/ne/neo4j/package.nix
@@ -15,11 +15,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "neo4j";
-  version = "2026.09.0";
+  version = "2026.10.1";
 
   src = fetchurl {
     url = "https://neo4j.com/artifact.php?name=neo4j-community-${finalAttrs.version}-unix.tar.gz";
-    hash = "sha256-zaoJBdmlM7u8R00jnCaPaZeJgutcoxd2ZsBMl5LRw5k=";
+    hash = "sha256-r89JhtR9E92QhCfTAdWpJ4sux9YVoSu0DiIIfH4TPng=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
