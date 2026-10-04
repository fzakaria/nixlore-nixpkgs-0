From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-shell: 1.16.0 -> 1.17.0
Date: Sun, 04 Oct 2026 15:12:33 +0000
Message-ID: <570186.patch.0c1d55f4ec15@nixpkgs.nixlore.dev>
In-Reply-To: <570186@nixpkgs.nixlore.dev>
References: <570186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570186/commits/0c1d55f4ec1539cb0b52af467227b371b0220047
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-cloud-shell-v1.17.0/packages/google-cloud-shell/CHANGELOG.md
---
 .../development/python-modules/google-cloud-shell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-shell/default.nix b/pkgs/development/python-modules/google-cloud-shell/default.nix
index 4cfe560016dc..c23f31fd3d7c 100644
--- a/pkgs/development/python-modules/google-cloud-shell/default.nix
+++ b/pkgs/development/python-modules/google-cloud-shell/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-shell";
-  version = "1.16.0";
+  version = "1.17.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_shell";
     inherit (finalAttrs) version;
-    hash = "sha256-e0RMNqR4jxA+hwlNM2Lyspsh9WKfQRWndZ1oZJMRZoI=";
+    hash = "sha256-nq2NG5AZbcKQsDQHNEnN5xeNMoaz5/pXpLW5b3T4V40=";
   };
 
   build-system = [ setuptools ];
