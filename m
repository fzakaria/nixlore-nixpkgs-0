From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lazr-uri: 1.0.8 -> 4.0.0
Date: Thu, 06 Aug 2026 23:38:32 +0000
Message-ID: <550040.patch.db6235f68527@nixpkgs.nixlore.dev>
In-Reply-To: <550040@nixpkgs.nixlore.dev>
References: <550040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550040/commits/db6235f68527e1ce0c2855ee5bf735d5e15bca26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazr-uri/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lazr-uri/default.nix b/pkgs/development/python-modules/lazr-uri/default.nix
index 865e31896759..e9e1bfb9df4e 100644
--- a/pkgs/development/python-modules/lazr-uri/default.nix
+++ b/pkgs/development/python-modules/lazr-uri/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "lazr-uri";
-  version = "1.0.8";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "lazr_uri";
     inherit version;
-    hash = "sha256-DkWFTrImh5WN+4B2Vf9+CVsXZb5kniTMxYGTTQM307Q=";
+    hash = "sha256-1KTkS3yHJpq2wB39TEYLjwSS4jd8QhUVfChZKYiO/lw=";
   };
 
   build-system = [ setuptools ];
