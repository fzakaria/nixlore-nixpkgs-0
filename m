From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rjsmin: 1.2.5 -> 1.3.0
Date: Mon, 19 Oct 2026 03:41:17 +0000
Message-ID: <575834.patch.5b2f28229400@nixpkgs.nixlore.dev>
In-Reply-To: <575834@nixpkgs.nixlore.dev>
References: <575834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575834/commits/5b2f28229400855870616167690184eacfba8046
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rjsmin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rjsmin/default.nix b/pkgs/development/python-modules/rjsmin/default.nix
index d634ca3c5f94..49305f236355 100644
--- a/pkgs/development/python-modules/rjsmin/default.nix
+++ b/pkgs/development/python-modules/rjsmin/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "rjsmin";
-  version = "1.2.5";
+  version = "1.3.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-o/gECwJz3sdz4OgH6GpNCpU1UWwKCjWqG7bebhW7Hwk=";
+    hash = "sha256-fC71fVXi122wwND3OZxsXv3plcZ3sZC6MPuUAZ+UoH4=";
   };
 
   # The package does not ship tests, and the setup machinery confuses
