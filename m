From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: 3.3.5 -> 3.3.8
Date: Sat, 21 Mar 2026 09:03:37 +0000
Message-ID: <501893.patch.a0d4f84468b3@nixpkgs.nixlore.dev>
In-Reply-To: <501893@nixpkgs.nixlore.dev>
References: <501893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501893/commits/a0d4f84468b355c5eaf81093376a83afc5cc83ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/494664 / CVE-2026-26981
Fixes https://github.com/NixOS/nixpkgs/issues/496657 / CVE-2026-27622

Changes:
https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.3.8
https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.3.7
https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.3.6
(cherry picked from commit 9276f66460637b6d326082fadf4e3b25f28301f9)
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
