From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-vision: 3.15.0 -> 3.16.0
Date: Thu, 08 Oct 2026 06:19:54 +0000
Message-ID: <571620.patch.aa996f5628e2@nixpkgs.nixlore.dev>
In-Reply-To: <571620@nixpkgs.nixlore.dev>
References: <571620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571620/commits/aa996f5628e2eb88e92a155ae263b5ebcf8a77d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-vision/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-vision/default.nix b/pkgs/development/python-modules/google-cloud-vision/default.nix
index b49c67e1b64a..9624dbfcb9a2 100644
--- a/pkgs/development/python-modules/google-cloud-vision/default.nix
+++ b/pkgs/development/python-modules/google-cloud-vision/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-vision";
-  version = "3.15.0";
+  version = "3.16.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_vision";
     inherit (finalAttrs) version;
-    hash = "sha256-7St5ygWlipKewRIlmpyqaYUJ9jSHYqjs7TMQ5lcqbHA=";
+    hash = "sha256-3L9YS3kR9zecq4j7+cMryNGfFnGPlZTX/WWvIyRrAbA=";
   };
 
   build-system = [ setuptools ];
