From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysillaprism: 0.2.0 -> 0.2.1
Date: Sun, 27 Sep 2026 06:54:25 +0000
Message-ID: <567351.patch.cd64f70e6b99@nixpkgs.nixlore.dev>
In-Reply-To: <567351@nixpkgs.nixlore.dev>
References: <567351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567351/commits/cd64f70e6b997a118d6b1f1bffbe05336d6b6917
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysillaprism/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysillaprism/default.nix b/pkgs/development/python-modules/pysillaprism/default.nix
index c1cddd06321e..f82219ded274 100644
--- a/pkgs/development/python-modules/pysillaprism/default.nix
+++ b/pkgs/development/python-modules/pysillaprism/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysillaprism";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ebaschiera";
     repo = "pysillaprism";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KpjKn62KOivu95thLeHiU8U+9xK1oVdE+yWN7NGFEA0=";
+    hash = "sha256-EkaHeudneVUlbH1dxF1uIXEnh4tfIppp9DzFz9L2GuM=";
   };
 
   build-system = [ hatchling ];
