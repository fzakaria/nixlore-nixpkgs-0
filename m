From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zodbpickle: 4.5 -> 4.6
Date: Mon, 23 Nov 2026 01:55:01 +0000
Message-ID: <591936.patch.4d4fa7912932@nixpkgs.nixlore.dev>
In-Reply-To: <591936@nixpkgs.nixlore.dev>
References: <591936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591936/commits/4d4fa7912932606c322b088e996d866a54d1c246
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zodbpickle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zodbpickle/default.nix b/pkgs/development/python-modules/zodbpickle/default.nix
index 514f0dfc3793..b84c61df19d4 100644
--- a/pkgs/development/python-modules/zodbpickle/default.nix
+++ b/pkgs/development/python-modules/zodbpickle/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "zodbpickle";
-  version = "4.5";
+  version = "4.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Z9QpXdtoskEP5BcJT/4aiw7UGDTuMIAg9Y7htjPh91E=";
+    hash = "sha256-9mt+3Ck8P3He3Z+RgclszstYNWD1Ey3g+/0HJ7n26qE=";
   };
 
   build-system = [ setuptools ];
