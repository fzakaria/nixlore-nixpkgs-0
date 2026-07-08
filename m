From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyleri: 1.5.0 -> 1.5.1
Date: Wed, 08 Jul 2026 19:39:36 +0000
Message-ID: <539698.patch.23b4e27e4a64@nixpkgs.nixlore.dev>
In-Reply-To: <539698@nixpkgs.nixlore.dev>
References: <539698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539698/commits/23b4e27e4a6432eeffffa36e31b67df8f14ea509
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyleri/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyleri/default.nix b/pkgs/development/python-modules/pyleri/default.nix
index af5005a18bdf..8812015925bd 100644
--- a/pkgs/development/python-modules/pyleri/default.nix
+++ b/pkgs/development/python-modules/pyleri/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyleri";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cesbit";
     repo = "pyleri";
     tag = "v${version}";
-    hash = "sha256-5umFhP6t0Aezm4ecjg4ix18JhC0mm+bjyIZYqBHZMmI=";
+    hash = "sha256-EmdQdUKFkt3sERU0Q4JOdoiFIvtRIRIl4V4BTId7Ngo=";
   };
 
   build-system = [ setuptools ];
