From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyiceberg: set pname to "pyiceberg" to match the attrname
Date: Sun, 05 Jul 2026 19:39:58 +0000
Message-ID: <538762.patch.f32a6ae08c30@nixpkgs.nixlore.dev>
In-Reply-To: <538762@nixpkgs.nixlore.dev>
References: <538762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538762/commits/f32a6ae08c309b7f7d012ab26af2a24b10a453c2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyiceberg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
index 49156390e087..34b6b14ef07d 100644
--- a/pkgs/development/python-modules/pyiceberg/default.nix
+++ b/pkgs/development/python-modules/pyiceberg/default.nix
@@ -59,7 +59,7 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  pname = "iceberg-python";
+  pname = "pyiceberg";
   version = "0.11.1";
   pyproject = true;
 
