From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apify-fingerprint-datapoints: 0.16.0 -> 0.17.0
Date: Wed, 02 Dec 2026 08:35:08 +0000
Message-ID: <596485.patch.63dd1ba73a8c@nixpkgs.nixlore.dev>
In-Reply-To: <596485@nixpkgs.nixlore.dev>
References: <596485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596485/commits/63dd1ba73a8c920776b25b9c8c5379784b5722ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apify-fingerprint-datapoints/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix b/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
index c372ad7dc085..bf95aabdd222 100644
--- a/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
+++ b/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apify-fingerprint-datapoints";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "apify_fingerprint_datapoints";
     inherit (finalAttrs) version;
-    hash = "sha256-DRh7+NJFZqUX+RWtjhaCCOSrR/6l6QCwjp0OfpunHag=";
+    hash = "sha256-lASsGVbBM+8qK/861wDQ/mBqOto8BrE8uYu03R28aRs=";
   };
 
   build-system = [ hatchling ];
