From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-machineid: 0.8.0 -> 0.8.1
Date: Tue, 14 Oct 2025 20:08:23 +0000
Message-ID: <452047.patch.65c4e7462a18@nixpkgs.nixlore.dev>
In-Reply-To: <452047@nixpkgs.nixlore.dev>
References: <452047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452047/commits/65c4e7462a18ea1ca5870420d11f2899a94f41cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-machineid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-machineid/default.nix b/pkgs/development/python-modules/py-machineid/default.nix
index 332ff82cd9bf..f4d72af682c7 100644
--- a/pkgs/development/python-modules/py-machineid/default.nix
+++ b/pkgs/development/python-modules/py-machineid/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "py-machineid";
-  version = "0.8.0";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-VRXV+XeQc9DKouiq8VoP3QrUJH/QuG2cRHQxyW0+NGc=";
+    hash = "sha256-5QQWIhI1yHR1nhnLZOhJne8Sr8K9/9N3v9aPR395ncg=";
   };
 
   build-system = [ setuptools ];
