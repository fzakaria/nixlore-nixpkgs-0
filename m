From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.refoss-ha: 1.2.5 -> 1.2.6
Date: Sat, 17 Oct 2026 10:34:49 +0000
Message-ID: <575206.patch.20c080a541f4@nixpkgs.nixlore.dev>
In-Reply-To: <575206@nixpkgs.nixlore.dev>
References: <575206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575206/commits/20c080a541f451d25bc2d11f91bf4c45ac84196a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/refoss-ha/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/refoss-ha/default.nix b/pkgs/development/python-modules/refoss-ha/default.nix
index 3f02a1951a0e..58da06a2fd57 100644
--- a/pkgs/development/python-modules/refoss-ha/default.nix
+++ b/pkgs/development/python-modules/refoss-ha/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "refoss-ha";
-  version = "1.2.5";
+  version = "1.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ashionky";
     repo = "refoss_ha";
     tag = "v${version}";
-    hash = "sha256-HLPTXE16PizldeURVmoxcRVci12lc1PsCKH+gA1hr8Y=";
+    hash = "sha256-hU4PzkJNacCLRkMr9mRqORNhEkqiztkprYssyVTpoOQ=";
   };
 
   build-system = [ setuptools ];
