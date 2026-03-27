From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-runtimeconfig: 0.36.0 -> 0.37.2
Date: Fri, 27 Mar 2026 18:29:22 +0000
Message-ID: <504190.patch.6f31b5a30b2b@nixpkgs.nixlore.dev>
In-Reply-To: <504190@nixpkgs.nixlore.dev>
References: <504190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504190/commits/6f31b5a30b2b79f4c772faeb8a3147a81dce3ea3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-runtimeconfig/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-runtimeconfig/default.nix b/pkgs/development/python-modules/google-cloud-runtimeconfig/default.nix
index a95c4b24006c..3f7b3e0b0996 100644
--- a/pkgs/development/python-modules/google-cloud-runtimeconfig/default.nix
+++ b/pkgs/development/python-modules/google-cloud-runtimeconfig/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-runtimeconfig";
-  version = "0.36.0";
+  version = "0.37.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_runtimeconfig";
     inherit version;
-    hash = "sha256-+pDFyELolBTJfz/RIoNbGNHC30tyKhZ7D6XiQTKO2t0=";
+    hash = "sha256-ku0bmZc0LIdCRzhoCea21k+KVvAy7tF1Kw9WIaSBlUs=";
   };
 
   build-system = [ setuptools ];
