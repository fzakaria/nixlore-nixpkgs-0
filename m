From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] tamarin-prover: drop thoughtpolice as maintainer
Date: Sun, 17 May 2026 14:03:24 +0000
Message-ID: <521260.patch.b29c6b8f9cdd@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/b29c6b8f9cddd6ef505a162877fdbdf5668c1022
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reaction to pings in haskell related PRs for a long time.
---
 pkgs/by-name/ta/tamarin-prover/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tamarin-prover/package.nix b/pkgs/by-name/ta/tamarin-prover/package.nix
index f9fc7fbbb31d..a1b46a8bd22a 100644
--- a/pkgs/by-name/ta/tamarin-prover/package.nix
+++ b/pkgs/by-name/ta/tamarin-prover/package.nix
@@ -35,7 +35,7 @@ let
     license = lib.licenses.gpl3;
     homepage = "https://tamarin-prover.github.io";
     description = "Security protocol verification in the symbolic model";
-    maintainers = [ lib.maintainers.thoughtpolice ];
+    maintainers = [ ];
     hydraPlatforms = lib.platforms.linux; # maude is broken on darwin
   };
 
