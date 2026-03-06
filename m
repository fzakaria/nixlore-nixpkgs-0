From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-swiftclient: 4.9.0 -> 4.10.0
Date: Fri, 06 Mar 2026 11:49:23 +0000
Message-ID: <497188.patch.1e0703700d63@nixpkgs.nixlore.dev>
In-Reply-To: <497188@nixpkgs.nixlore.dev>
References: <497188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497188/commits/1e0703700d63f98ad82b7f035633a1d9399a0994
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-swiftclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-swiftclient/default.nix b/pkgs/development/python-modules/python-swiftclient/default.nix
index af7def06f0c7..a7e75539ed87 100644
--- a/pkgs/development/python-modules/python-swiftclient/default.nix
+++ b/pkgs/development/python-modules/python-swiftclient/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "python-swiftclient";
-  version = "4.9.0";
+  version = "4.10.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_swiftclient";
     inherit version;
-    hash = "sha256-niB7guwxeG8Q24/vbiBWgcJJl6C2ANKKGU+dFakO13I=";
+    hash = "sha256-mBiRq8f7NVsmboI98+y4DlwmfFeTT7UJS7EC3a9+Ub4=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
