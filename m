From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipy: 1.01 -> 1.2
Date: Tue, 10 Nov 2026 03:34:03 +0000
Message-ID: <585892.patch.6253ec90ae5c@nixpkgs.nixlore.dev>
In-Reply-To: <585892@nixpkgs.nixlore.dev>
References: <585892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585892/commits/6253ec90ae5c5f943bf3aeaf53cde4d003491970
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/python-modules/ipy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ipy/default.nix b/pkgs/development/python-modules/ipy/default.nix
index 8da474ed305b..cffed81326aa 100644
--- a/pkgs/development/python-modules/ipy/default.nix
+++ b/pkgs/development/python-modules/ipy/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "ipy";
-  version = "1.01";
+  version = "1.2";
   pyproject = true;
 
   src = fetchPypi {
-    pname = "IPy";
+    pname = "ipy";
     inherit version;
-    hash = "sha256-7eynQd6i1UrKVo+iN0AojD/obA8+pwA0RXHp7xSnzBo=";
+    hash = "sha256-wUXmZOhGQvrIdaBD+rGgtQvWUpc4XcQ42/4l8k5lrGE=";
   };
 
   build-system = [ setuptools ];
