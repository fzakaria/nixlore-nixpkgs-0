From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-runtimeconfig: 0.36.0 -> 0.37.2
Date: Fri, 30 Oct 2026 15:55:15 +0000
Message-ID: <581028.patch.4b3373691ced@nixpkgs.nixlore.dev>
In-Reply-To: <581028@nixpkgs.nixlore.dev>
References: <581028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581028/commits/4b3373691cedc736e0ba03691ae0e28eb400a3da
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/python-runtimeconfig/blob/v0.37.2/CHANGELOG.md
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
