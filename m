From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.napari-console: 0.1.4 -> 0.1.5
Date: Sun, 25 Oct 2026 02:10:04 +0000
Message-ID: <578602.patch.67af854c0044@nixpkgs.nixlore.dev>
In-Reply-To: <578602@nixpkgs.nixlore.dev>
References: <578602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578602/commits/67af854c00441cc74fc8d66ec2682533c692014c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napari-console/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/napari-console/default.nix b/pkgs/development/python-modules/napari-console/default.nix
index 334304cad94a..b55288bf05aa 100644
--- a/pkgs/development/python-modules/napari-console/default.nix
+++ b/pkgs/development/python-modules/napari-console/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "napari-console";
-  version = "0.1.4";
+  version = "0.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "napari";
     repo = "napari-console";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z1pyG31g+fvTNLbWc2W56zDf33HCx8PvPKwIIc/x2VA=";
+    hash = "sha256-2Cbjm/SB2/ULrHkO0zS5VLgc+4T1lc/cx+mdABMpEG4=";
   };
 
   build-system = [
