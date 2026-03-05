From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: 3.3.5 -> 3.4.6
Date: Thu, 05 Mar 2026 22:13:08 +0000
Message-ID: <497004.patch.405358b1d56f@nixpkgs.nixlore.dev>
In-Reply-To: <497004@nixpkgs.nixlore.dev>
References: <497004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497004/commits/405358b1d56fbb08aef34ec5ac84ef2d1a65245c
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openexr/3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index 24287d428065..65fc43b679a9 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation rec {
   pname = "openexr";
-  version = "3.3.5";
+  version = "3.4.6";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
