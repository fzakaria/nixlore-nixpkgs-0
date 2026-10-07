From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-iam-logging: 1.8.0 -> 1.9.0
Date: Wed, 07 Oct 2026 14:48:58 +0000
Message-ID: <571350.patch.1474d88248bb@nixpkgs.nixlore.dev>
In-Reply-To: <571350@nixpkgs.nixlore.dev>
References: <571350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571350/commits/1474d88248bb72662c9ed4dd6a34a2935b048d24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-iam-logging/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-iam-logging/default.nix b/pkgs/development/python-modules/google-cloud-iam-logging/default.nix
index a7d2fc90a01e..82efe91cb190 100644
--- a/pkgs/development/python-modules/google-cloud-iam-logging/default.nix
+++ b/pkgs/development/python-modules/google-cloud-iam-logging/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-iam-logging";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_iam_logging";
     inherit (finalAttrs) version;
-    hash = "sha256-SOugq2vFHefdkFsc4haDahmOjioWSZtL4iUfQlgqwCg=";
+    hash = "sha256-6L0wwpsDxHIuGtun+hkyRhFwI3euUt68dUD3JmlrZn8=";
   };
 
   build-system = [ setuptools ];
