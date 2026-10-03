From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-os-config: 1.25.0 -> 1.26.0
Date: Sat, 03 Oct 2026 16:19:43 +0000
Message-ID: <569886.patch.28871cfa6202@nixpkgs.nixlore.dev>
In-Reply-To: <569886@nixpkgs.nixlore.dev>
References: <569886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569886/commits/28871cfa62029503c81feea800f1fc8fd5e2d908
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-os-config/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-os-config/default.nix b/pkgs/development/python-modules/google-cloud-os-config/default.nix
index fa5d7857a313..ae2e7f7416b8 100644
--- a/pkgs/development/python-modules/google-cloud-os-config/default.nix
+++ b/pkgs/development/python-modules/google-cloud-os-config/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-os-config";
-  version = "1.25.0";
+  version = "1.26.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_os_config";
     inherit version;
-    hash = "sha256-LgJxfWoNq+j26/e5s36yi19w4zWL18rwzdvPhDswPaE=";
+    hash = "sha256-UfWpARWvtg6oTg8OS5OMQGfP8VyvzRij4JvLkjwkptA=";
   };
 
   build-system = [ setuptools ];
