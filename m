From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-language: 2.21.0 -> 2.22.0
Date: Mon, 12 Oct 2026 19:05:25 +0000
Message-ID: <573317.patch.1fc60424168c@nixpkgs.nixlore.dev>
In-Reply-To: <573317@nixpkgs.nixlore.dev>
References: <573317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573317/commits/1fc60424168cfbd360de8433cebe9c25cf9c7e9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-language/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-language/default.nix b/pkgs/development/python-modules/google-cloud-language/default.nix
index c941e3664e0c..ff4ce2a50bcf 100644
--- a/pkgs/development/python-modules/google-cloud-language/default.nix
+++ b/pkgs/development/python-modules/google-cloud-language/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-language";
-  version = "2.21.0";
+  version = "2.22.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_language";
     inherit (finalAttrs) version;
-    hash = "sha256-MPDmkVDJckVeJUOaCA97VjDyC9QE3O+KVq5QP5Skvm0=";
+    hash = "sha256-g5IRZQz65+cIfFOnA7gfdTq3C61HyR47jJbKMAwa7kU=";
   };
 
   build-system = [ setuptools ];
