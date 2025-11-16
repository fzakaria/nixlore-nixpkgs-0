From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.google-cloud-dns: 0.35.1 -> 0.36.0
Date: Sun, 16 Nov 2025 15:11:31 +0000
Message-ID: <462262.patch.9bbf5de1a8e4@nixpkgs.nixlore.dev>
In-Reply-To: <462262@nixpkgs.nixlore.dev>
References: <462262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462262/commits/9bbf5de1a8e41c8806d8eeaa5a5552b92bf1bb77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-cloud-dns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-dns/default.nix b/pkgs/development/python-modules/google-cloud-dns/default.nix
index 5e1eae819e12..4bd9b81d6c29 100644
--- a/pkgs/development/python-modules/google-cloud-dns/default.nix
+++ b/pkgs/development/python-modules/google-cloud-dns/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-dns";
-  version = "0.35.1";
+  version = "0.36.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "google_cloud_dns";
     inherit version;
-    hash = "sha256-lU9EYV16tv/NBjJOL552D5awffH83bAkuaEJ0LMwqR8=";
+    hash = "sha256-SwpOx2wnOQHUixtzEyw/3NMYdIUMpkJM115tYxrjcR4=";
   };
 
   build-system = [ setuptools ];
