From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ome-zarr-models: 1.6 -> 1.7
Date: Fri, 24 Apr 2026 05:13:08 +0000
Message-ID: <512996.patch.6fea84331816@nixpkgs.nixlore.dev>
In-Reply-To: <512996@nixpkgs.nixlore.dev>
References: <512996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512996/commits/6fea84331816df76836db591de9461a2b5badd35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ome-zarr-models/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ome-zarr-models/default.nix b/pkgs/development/python-modules/ome-zarr-models/default.nix
index b2845786c753..2446794262ad 100644
--- a/pkgs/development/python-modules/ome-zarr-models/default.nix
+++ b/pkgs/development/python-modules/ome-zarr-models/default.nix
@@ -23,14 +23,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ome-zarr-models";
-  version = "1.6";
+  version = "1.7";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ome-zarr-models";
     repo = "ome-zarr-models-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z2qBQhgijJB8O5smlJ4Y0FMS6UoMZcHVIJn5JuYq/IU=";
+    hash = "sha256-UT/LvbTGo6UueEUwELqnfhERvxtg04Ukrcpo1yTa80c=";
   };
 
   build-system = [
