From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-access-context-manager: 0.4.0 -> 0.5.0
Date: Sat, 09 May 2026 20:35:30 +0000
Message-ID: <518493.patch.b042afc9415a@nixpkgs.nixlore.dev>
In-Reply-To: <518493@nixpkgs.nixlore.dev>
References: <518493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518493/commits/b042afc9415a5368d6a287095090443e2b412693
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-access-context-manager/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix b/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
index 11759ab0da56..2ee1890b66ee 100644
--- a/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
+++ b/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-access-context-manager";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_access_context_manager";
     inherit (finalAttrs) version;
-    hash = "sha256-IbnGOozCLKe61oTaFZW19FkA0UO4D+fByc9e/4zzqrA=";
+    hash = "sha256-lQzmWXMIWB4//TeP/TheoOFsCZzdVmkyhXzBDF53R1I=";
   };
 
   build-system = [ setuptools ];
