From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.google-cloud-run: 0.13.0 -> 0.15.0
Date: Wed, 21 Jan 2026 17:23:09 +0000
Message-ID: <482357.patch.4d05a68621f4@nixpkgs.nixlore.dev>
In-Reply-To: <482357@nixpkgs.nixlore.dev>
References: <482357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482357/commits/4d05a68621f4832b697096a81cadb1b712995295
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-cloud-run/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-run/default.nix b/pkgs/development/python-modules/google-cloud-run/default.nix
index 26d895b62960..59d07bd26416 100644
--- a/pkgs/development/python-modules/google-cloud-run/default.nix
+++ b/pkgs/development/python-modules/google-cloud-run/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-run";
-  version = "0.13.0";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_run";
     inherit version;
-    hash = "sha256-l1NK1206LCBH0STAoKKUpIIvzCQzHroPKUyt+xk8Sa0=";
+    hash = "sha256-FY8mRkP5gr+k9PGPnijFbqAOqVwki8inRuFZtTivq1c=";
   };
 
   build-system = [ setuptools ];
