From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-container: 2.66.0 -> 2.67.0
Date: Tue, 06 Oct 2026 05:48:28 +0000
Message-ID: <570774.patch.b1baab0ef4ff@nixpkgs.nixlore.dev>
In-Reply-To: <570774@nixpkgs.nixlore.dev>
References: <570774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570774/commits/b1baab0ef4ff72f2fbcb651d32e2c161cd18e78e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-container/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-container/default.nix b/pkgs/development/python-modules/google-cloud-container/default.nix
index b1bcb82780c9..994f741a3b03 100644
--- a/pkgs/development/python-modules/google-cloud-container/default.nix
+++ b/pkgs/development/python-modules/google-cloud-container/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-container";
-  version = "2.66.0";
+  version = "2.67.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_container";
     inherit (finalAttrs) version;
-    hash = "sha256-wCKi7VNx4Rac4rlHRi641R1MzTAoxiHvaZQot2a+DNw=";
+    hash = "sha256-cndTX//X+06Xx6lDc8GxI9DH+uZ44QjexdfO1yGCxqU=";
   };
 
   build-system = [ setuptools ];
