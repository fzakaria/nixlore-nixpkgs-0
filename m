From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hueble: 2.2.0 -> 2.2.1
Date: Tue, 14 Apr 2026 04:30:27 +0000
Message-ID: <509814.patch.8b87850e493f@nixpkgs.nixlore.dev>
In-Reply-To: <509814@nixpkgs.nixlore.dev>
References: <509814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509814/commits/8b87850e493f1d37b490aa97d672127fea4d62a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hueble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hueble/default.nix b/pkgs/development/python-modules/hueble/default.nix
index 883ff3f88446..051b1bd68303 100644
--- a/pkgs/development/python-modules/hueble/default.nix
+++ b/pkgs/development/python-modules/hueble/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "hueble";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "flip-dots";
     repo = "HueBLE";
     tag = "v${version}";
-    hash = "sha256-BokZeQMgOseIlxs4u5BpYmGLKCM5IwSCvV8ic0ZVIeI=";
+    hash = "sha256-JbihHDG44PeS6rxUOXSRF9NlH/smUGz3/JrCmXqTT5s=";
   };
 
   build-system = [ setuptools ];
