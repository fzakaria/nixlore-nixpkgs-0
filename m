From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lazr-uri: 1.0.7 -> 1.0.8
Date: Thu, 23 Apr 2026 00:07:57 +0000
Message-ID: <512595.patch.1ba513f3a700@nixpkgs.nixlore.dev>
In-Reply-To: <512595@nixpkgs.nixlore.dev>
References: <512595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512595/commits/1ba513f3a700ca72c7f030e9f618a221b9cc59d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazr-uri/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lazr-uri/default.nix b/pkgs/development/python-modules/lazr-uri/default.nix
index 34f63c921fb0..865e31896759 100644
--- a/pkgs/development/python-modules/lazr-uri/default.nix
+++ b/pkgs/development/python-modules/lazr-uri/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "lazr-uri";
-  version = "1.0.7";
+  version = "1.0.8";
   pyproject = true;
 
   src = fetchPypi {
     pname = "lazr_uri";
     inherit version;
-    hash = "sha256-7Qz28zPkUBFHUq+xzgwpnDasSxCQY+tQNUxPh/glo+4=";
+    hash = "sha256-DkWFTrImh5WN+4B2Vf9+CVsXZb5kniTMxYGTTQM307Q=";
   };
 
   build-system = [ setuptools ];
