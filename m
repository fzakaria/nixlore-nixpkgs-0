From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeciv: 3.2.6 -> 3.2.7
Date: Fri, 06 Nov 2026 04:40:43 +0000
Message-ID: <583865.patch.56f7dab876e3@nixpkgs.nixlore.dev>
In-Reply-To: <583865@nixpkgs.nixlore.dev>
References: <583865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583865/commits/56f7dab876e3e4546e463bc974111ee34b0aa643
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeciv/package.nix b/pkgs/by-name/fr/freeciv/package.nix
index 4851885973d2..c92e0d38e5f6 100644
--- a/pkgs/by-name/fr/freeciv/package.nix
+++ b/pkgs/by-name/fr/freeciv/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeciv";
-  version = "3.2.6";
+  version = "3.2.7";
 
   src = fetchFromGitHub {
     owner = "freeciv";
     repo = "freeciv";
     tag = "R${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-tclfdhD9fheHxeU/t2khNU+ppWZOLzJWfWR3f7wnBUk=";
+    hash = "sha256-w7NxtcWc5aHlJFveSFbl05vm/iim+Nhu10Hetk1E7tU=";
   };
 
   postPatch = ''
