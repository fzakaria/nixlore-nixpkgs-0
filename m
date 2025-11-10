From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidwar5: 5.6.5 -> 5.6.6
Date: Mon, 10 Nov 2025 13:41:25 +0000
Message-ID: <460341.patch.a51c20606cc0@nixpkgs.nixlore.dev>
In-Reply-To: <460341@nixpkgs.nixlore.dev>
References: <460341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460341/commits/a51c20606cc09bd6715cc32c36efe11ffa8a4c57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/liquidwar/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/liquidwar/5.nix b/pkgs/games/liquidwar/5.nix
index 1d49a6cef6e7..65dbcc58b065 100644
--- a/pkgs/games/liquidwar/5.nix
+++ b/pkgs/games/liquidwar/5.nix
@@ -5,11 +5,11 @@
   allegro,
 }:
 stdenv.mkDerivation rec {
-  version = "5.6.5";
+  version = "5.6.6";
   pname = "liquidwar5";
   src = fetchurl {
     url = "http://www.ufoot.org/download/liquidwar/v5/${version}/liquidwar-${version}.tar.gz";
-    sha256 = "2tCqhN1BbK0FVCHtm0DfOe+ueNPfdZwFg8ZMVPfy/18=";
+    sha256 = "sha256-JF2AZuzDiCm9EQ8AiQ6230TgmMgML7yJpG80BFqsQ/c=";
   };
 
   buildInputs = [ allegro ];
