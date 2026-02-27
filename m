From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: 3.3.5 -> 3.3.8
Date: Fri, 27 Feb 2026 21:29:58 +0000
Message-ID: <494981.patch.9276f6646063@nixpkgs.nixlore.dev>
In-Reply-To: <494981@nixpkgs.nixlore.dev>
References: <494981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494981/commits/9276f66460637b6d326082fadf4e3b25f28301f9
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/494664 / CVE-2026-26981
Fixes https://github.com/NixOS/nixpkgs/issues/496657 / CVE-2026-27622

Changes:
https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.3.8
https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.3.7
https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.3.6
---
 pkgs/development/libraries/openexr/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index 24287d428065..70353953b642 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openexr";
-  version = "3.3.5";
+  version = "3.3.8";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openexr";
     rev = "v${version}";
-    hash = "sha256-J1SButHDPy0gGkVOZKfemaMF0MY/lifB5n39+3GRKR8=";
+    hash = "sha256-bJJdfr+OybCl8L27m1uRynGaU1V8D70bSzQjkDuqMDU=";
   };
 
   outputs = [
