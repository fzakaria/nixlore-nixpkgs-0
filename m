From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meshcore: 2.3.15 -> 2.3.16
Date: Thu, 15 Oct 2026 22:01:49 +0000
Message-ID: <574629.patch.b824e30c9466@nixpkgs.nixlore.dev>
In-Reply-To: <574629@nixpkgs.nixlore.dev>
References: <574629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574629/commits/b824e30c946613bc82351c42825b16ef68d5c2c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meshcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meshcore/default.nix b/pkgs/development/python-modules/meshcore/default.nix
index 22799328a766..9f481cb70ca4 100644
--- a/pkgs/development/python-modules/meshcore/default.nix
+++ b/pkgs/development/python-modules/meshcore/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "meshcore";
-  version = "2.3.15";
+  version = "2.3.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meshcore-dev";
     repo = "meshcore_py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y3g77wL0JTbo6IY96JPLUnYmS2FfLDCrCLA0Q4ZmFOk=";
+    hash = "sha256-/xskGCBSw/AYOOnIKdRD/vpWNGJCzUfVpT1rqIpycs8=";
   };
 
   build-system = [ hatchling ];
