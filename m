From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] narsil: 1.4.0-174-gd19206481 -> 1.4.0-192-gf4c034d37
Date: Tue, 22 Sep 2026 18:13:56 +0000
Message-ID: <565962.patch.84444c350107@nixpkgs.nixlore.dev>
In-Reply-To: <565962@nixpkgs.nixlore.dev>
References: <565962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565962/commits/84444c3501075d837cceba4ffd989366a4cc51e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/narsil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/narsil/package.nix b/pkgs/by-name/na/narsil/package.nix
index ab590ea37bea..904dda777ce1 100644
--- a/pkgs/by-name/na/narsil/package.nix
+++ b/pkgs/by-name/na/narsil/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "narsil";
-  version = "1.4.0-174-gd19206481";
+  version = "1.4.0-192-gf4c034d37";
 
   src = fetchFromGitHub {
     owner = "NickMcConnell";
     repo = "NarSil";
     tag = finalAttrs.version;
-    hash = "sha256-1OqADPdYbx2flCTu0VHSrarF2RG3n9gFrfZAFhBDP/U=";
+    hash = "sha256-pvmurfAzVjS+xtahcPSb4eN4O9le2a87OXcJ2l0imVE=";
   };
 
   passthru.updateScript = nix-update-script { };
