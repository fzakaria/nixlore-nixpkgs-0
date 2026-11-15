From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-roborock: 7.15.2 -> 7.22.2
Date: Sun, 15 Nov 2026 17:29:45 +0000
Message-ID: <588677.patch.95ae9cc62abd@nixpkgs.nixlore.dev>
In-Reply-To: <588677@nixpkgs.nixlore.dev>
References: <588677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588677/commits/95ae9cc62abd33f6f03abc20e68ecbd9b753b678
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-roborock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index a93470be1027..42392c923c97 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-roborock";
-  version = "7.15.2";
+  version = "7.22.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-roborock";
     repo = "python-roborock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9sfmdBws/F1D0tDGVr7YyzK7vr9AYYPJ5nfcrtyduiE=";
+    hash = "sha256-ujUxyeqQrIprFmDxtul413mN2FXE+/dfr4P/T4uJhbw=";
   };
 
   pythonRelaxDeps = [
