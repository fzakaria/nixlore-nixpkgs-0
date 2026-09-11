From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mojoshader: 0-unstable-2026-04-28 -> 0-unstable-2026-09-03
Date: Fri, 11 Sep 2026 03:49:10 +0000
Message-ID: <562120.patch.3865c812326d@nixpkgs.nixlore.dev>
In-Reply-To: <562120@nixpkgs.nixlore.dev>
References: <562120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562120/commits/3865c812326dd650dd356bb31b1584f07ef3a73d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mojoshader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mojoshader/package.nix b/pkgs/by-name/mo/mojoshader/package.nix
index 44d4c461d6e0..b92e5bf8c220 100644
--- a/pkgs/by-name/mo/mojoshader/package.nix
+++ b/pkgs/by-name/mo/mojoshader/package.nix
@@ -23,14 +23,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mojoshader";
-  version = "0-unstable-2026-04-28";
+  version = "0-unstable-2026-09-03";
 
   src = fetchFromGitHub {
     owner = "icculus";
     repo = "mojoshader";
-    rev = "6333f74dbd5644789a63e903816441b16c1e8b60";
+    rev = "ad5dff84830c2863c841f4b1f4e3df78c705b383";
     postCheckout = "git -C $out rev-parse HEAD > $out/.gitrev";
-    hash = "sha256-32gRoYFGzQksOccpM9qvhd4Q6PyyH3EpQ2rcOI7qfp4=";
+    hash = "sha256-rif2aHcjx+YIPRI9pKIA9wGYUVrIkTqu0f/p/0aN3J8=";
   };
 
   buildInputs = [ SDL2 ];
