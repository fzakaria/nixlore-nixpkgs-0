From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mojoshader: 0-unstable-2026-09-03 -> 0-unstable-2026-12-03
Date: Tue, 08 Dec 2026 14:52:45 +0000
Message-ID: <599372.patch.372ac7972157@nixpkgs.nixlore.dev>
In-Reply-To: <599372@nixpkgs.nixlore.dev>
References: <599372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599372/commits/372ac7972157740c594a3d43723ba2efa3af3913
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mojoshader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mojoshader/package.nix b/pkgs/by-name/mo/mojoshader/package.nix
index b92e5bf8c220..f60f496dd049 100644
--- a/pkgs/by-name/mo/mojoshader/package.nix
+++ b/pkgs/by-name/mo/mojoshader/package.nix
@@ -23,14 +23,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mojoshader";
-  version = "0-unstable-2026-09-03";
+  version = "0-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "icculus";
     repo = "mojoshader";
-    rev = "ad5dff84830c2863c841f4b1f4e3df78c705b383";
+    rev = "d4b40d87737d770fd62f256f9e718a65d223504f";
     postCheckout = "git -C $out rev-parse HEAD > $out/.gitrev";
-    hash = "sha256-rif2aHcjx+YIPRI9pKIA9wGYUVrIkTqu0f/p/0aN3J8=";
+    hash = "sha256-iQ2p4tcFvuGzAFBAA647GmRIA5M89E0m4F5UKpFW2Co=";
   };
 
   buildInputs = [ SDL2 ];
