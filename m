From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-videointelligence: 2.20.0 -> 2.21.0
Date: Thu, 08 Oct 2026 22:35:20 +0000
Message-ID: <571905.patch.239dfdae87c8@nixpkgs.nixlore.dev>
In-Reply-To: <571905@nixpkgs.nixlore.dev>
References: <571905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571905/commits/239dfdae87c8de06bdd297fcc191a27dcb0729c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-videointelligence/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-videointelligence/default.nix b/pkgs/development/python-modules/google-cloud-videointelligence/default.nix
index bd8325d2d9b9..f066fe0bffad 100644
--- a/pkgs/development/python-modules/google-cloud-videointelligence/default.nix
+++ b/pkgs/development/python-modules/google-cloud-videointelligence/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-videointelligence";
-  version = "2.20.0";
+  version = "2.21.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_videointelligence";
     inherit (finalAttrs) version;
-    hash = "sha256-5EktMzhD8EAZG0cw/1igpK6hAINQBTh5vEBY3fYtqKA=";
+    hash = "sha256-4gFsPRGVnhtS5NZAkfcey/5KnhDzleUQPJSbGZsO7L8=";
   };
 
   build-system = [ setuptools ];
