From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo4j: 2026.08.1 -> 2026.09.0
Date: Sun, 04 Oct 2026 08:24:05 +0000
Message-ID: <570093.patch.be0e01d79049@nixpkgs.nixlore.dev>
In-Reply-To: <570093@nixpkgs.nixlore.dev>
References: <570093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570093/commits/be0e01d79049a6c27ae7e80a2ab8052f32a6ca56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neo4j/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
index 8f92a649b8e8..596b9e2e7cb9 100644
--- a/pkgs/by-name/ne/neo4j/package.nix
+++ b/pkgs/by-name/ne/neo4j/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neo4j";
-  version = "2026.08.1";
+  version = "2026.09.0";
 
   src = fetchurl {
     url = "https://neo4j.com/artifact.php?name=neo4j-community-${finalAttrs.version}-unix.tar.gz";
-    hash = "sha256-bkuxVaS9Aqinp+g6VqynDfHNXZD/TdlLVA8g9J8AAIQ=";
+    hash = "sha256-zaoJBdmlM7u8R00jnCaPaZeJgutcoxd2ZsBMl5LRw5k=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
