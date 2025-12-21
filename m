From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: 3.52.1-unstable-2025-09-10 -> 3.52.1-unstable-2025-12-17
Date: Sun, 21 Dec 2025 03:15:40 +0000
Message-ID: <472864.patch.24758f9f348e@nixpkgs.nixlore.dev>
In-Reply-To: <472864@nixpkgs.nixlore.dev>
References: <472864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472864/commits/24758f9f348e9bced8fd521c311008c4c43e9107
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edl/package.nix b/pkgs/by-name/ed/edl/package.nix
index 125d72eed9d2..0f3dbe007739 100644
--- a/pkgs/by-name/ed/edl/package.nix
+++ b/pkgs/by-name/ed/edl/package.nix
@@ -8,15 +8,15 @@
 
 python3Packages.buildPythonPackage {
   pname = "edl";
-  version = "3.52.1-unstable-2025-09-10";
+  version = "3.52.1-unstable-2025-12-17";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bkerler";
     repo = "edl";
-    rev = "334028cd887a2960867750c403dbcad9cbe8c46b";
+    rev = "dffc6833ad51fb7e561c7c2bd26057edd18d9f7a";
     fetchSubmodules = true;
-    hash = "sha256-OYrncVbCJkeONeztfj7cB3QW1Q0tlF1b/LeuMqKiblk=";
+    hash = "sha256-wdcA+pw7kUA7kSWIv6Wi+vmFFWGuC5LLds1oeEeGpOE=";
   };
 
   propagatedBuildInputs = with python3Packages; [
