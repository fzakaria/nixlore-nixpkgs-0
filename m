From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-compute: 1.56.0 -> 1.58.0
Date: Tue, 17 Nov 2026 11:47:21 +0000
Message-ID: <589481.patch.36d54f3282d4@nixpkgs.nixlore.dev>
In-Reply-To: <589481@nixpkgs.nixlore.dev>
References: <589481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589481/commits/36d54f3282d47ff1b0e080589e12108effe2551c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-compute/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-compute/default.nix b/pkgs/development/python-modules/google-cloud-compute/default.nix
index ce8a08833276..69535e9b08ef 100644
--- a/pkgs/development/python-modules/google-cloud-compute/default.nix
+++ b/pkgs/development/python-modules/google-cloud-compute/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-compute";
-  version = "1.56.0";
+  version = "1.58.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_compute";
     inherit version;
-    hash = "sha256-rWM5y65nl51skTH9eVy/rN657CTHjJwAcso3zDhfrjA=";
+    hash = "sha256-L+nh/OkN5dK19azp6b5+8zSvbznlDl/2OoZQV3oSaOQ=";
   };
 
   build-system = [ setuptools ];
