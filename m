From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-automl: 2.20.0 -> 2.20.1
Date: Thu, 03 Sep 2026 07:18:41 +0000
Message-ID: <559413.patch.769b47332439@nixpkgs.nixlore.dev>
In-Reply-To: <559413@nixpkgs.nixlore.dev>
References: <559413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559413/commits/769b473324390d3232e0eda627d00d1e7b89882d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-automl/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-automl/default.nix b/pkgs/development/python-modules/google-cloud-automl/default.nix
index 5f97c6b3c6cb..e335357c393b 100644
--- a/pkgs/development/python-modules/google-cloud-automl/default.nix
+++ b/pkgs/development/python-modules/google-cloud-automl/default.nix
@@ -17,13 +17,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-automl";
-  version = "2.20.0";
+  version = "2.20.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_automl";
     inherit (finalAttrs) version;
-    hash = "sha256-3BaZODxm3KaDecL6iM0JQz9mOwaOvOTnb1HJ8sCOzEA=";
+    hash = "sha256-PIZ21kxcBgQXcJL77jNzy04qfaNsfBYy6WNAhIN+Bk0=";
   };
 
   build-system = [ setuptools ];
