From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spoof-mac: switch to hash, add missing version string
Date: Mon, 06 Apr 2026 23:34:02 +0000
Message-ID: <507417.patch.957f4b35eae1@nixpkgs.nixlore.dev>
In-Reply-To: <507417@nixpkgs.nixlore.dev>
References: <507417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507417/commits/957f4b35eae119052c348d8137ae0b562cf5cf9c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spoof-mac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spoof-mac/package.nix b/pkgs/by-name/sp/spoof-mac/package.nix
index 4476393baa53..608fd420bbea 100644
--- a/pkgs/by-name/sp/spoof-mac/package.nix
+++ b/pkgs/by-name/sp/spoof-mac/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonPackage {
   pname = "spoof-mac";
-  version = "unstable-2018-01-27";
+  version = "0-unstable-2018-01-27";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "feross";
     repo = "SpoofMAC";
     rev = "2cfc796150ef48009e9b765fe733e37d82c901e0";
-    sha256 = "sha256-Qiu0URjUyx8QDVQQUFGxPax0J80e2m4+bPJeqFoKxX8=";
+    hash = "sha256-Qiu0URjUyx8QDVQQUFGxPax0J80e2m4+bPJeqFoKxX8=";
   };
 
   propagatedBuildInputs = [ python3Packages.docopt ];
