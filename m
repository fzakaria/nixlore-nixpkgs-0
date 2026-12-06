From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-secret-manager: 2.32.0 -> 2.33.0
Date: Sun, 06 Dec 2026 08:13:37 +0000
Message-ID: <598241.patch.65adb7bfc5bd@nixpkgs.nixlore.dev>
In-Reply-To: <598241@nixpkgs.nixlore.dev>
References: <598241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598241/commits/65adb7bfc5bdddf70a08bd79d753568c593b3bb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-secret-manager/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-secret-manager/default.nix b/pkgs/development/python-modules/google-cloud-secret-manager/default.nix
index 1605fc05ac1c..aac985818980 100644
--- a/pkgs/development/python-modules/google-cloud-secret-manager/default.nix
+++ b/pkgs/development/python-modules/google-cloud-secret-manager/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-secret-manager";
-  version = "2.32.0";
+  version = "2.33.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_secret_manager";
     inherit version;
-    hash = "sha256-EEY19p8JT3F8rwtorfYj8PDPezI23LoS06UD6GNwF+g=";
+    hash = "sha256-2U3reKTxK37cSXjLWkHJ9LZtd2Ys/ViX7PV6GaCz6Ps=";
   };
 
   build-system = [ setuptools ];
