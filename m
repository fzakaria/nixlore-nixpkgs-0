From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-translate: 3.27.0 -> 3.28.0
Date: Wed, 07 Oct 2026 16:38:28 +0000
Message-ID: <571408.patch.2b2d1055066c@nixpkgs.nixlore.dev>
In-Reply-To: <571408@nixpkgs.nixlore.dev>
References: <571408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571408/commits/2b2d1055066cfe37ee02cb9e061d71582af405fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-translate/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-translate/default.nix b/pkgs/development/python-modules/google-cloud-translate/default.nix
index cacee6049bda..373b963c2904 100644
--- a/pkgs/development/python-modules/google-cloud-translate/default.nix
+++ b/pkgs/development/python-modules/google-cloud-translate/default.nix
@@ -16,13 +16,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-translate";
-  version = "3.27.0";
+  version = "3.28.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_translate";
     inherit version;
-    hash = "sha256-KueO8aqNu17JdnoI6rzjT9p7tFoHumeubg6tjP1flfc=";
+    hash = "sha256-5fVDRrgCdR1D+HH8fNcEaLmJmDCMx1aKSAo2pe9IDA0=";
   };
 
   build-system = [ setuptools ];
