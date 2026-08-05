From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ent: change license to cc-by-sa-40
Date: Wed, 05 Aug 2026 09:59:23 +0000
Message-ID: <549473.patch.017b7569dd38@nixpkgs.nixlore.dev>
In-Reply-To: <549473@nixpkgs.nixlore.dev>
References: <549473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549473/commits/017b7569dd385067fbc367a022d1537aec7ddfbc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/Fourmilab/ent_random_sequence_tester/blob/master/LICENSE.md
---
 pkgs/by-name/en/ent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/ent/package.nix b/pkgs/by-name/en/ent/package.nix
index c7d0595825b6..efa95d379dbd 100644
--- a/pkgs/by-name/en/ent/package.nix
+++ b/pkgs/by-name/en/ent/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
     description = "Pseudorandom Number Sequence Test Program";
     homepage = "https://www.fourmilab.ch/random/";
     platforms = lib.platforms.all;
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.cc-by-sa-40;
     mainProgram = "ent";
   };
 }
