From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygit2: 1.20.0 -> 1.20.1
Date: Sat, 10 Oct 2026 12:12:20 +0000
Message-ID: <572465.patch.7a45ad129f13@nixpkgs.nixlore.dev>
In-Reply-To: <572465@nixpkgs.nixlore.dev>
References: <572465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572465/commits/7a45ad129f13bd040eb91b9c04882f794e544c3a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/libgit2/pygit2/blob/v1.20.1/CHANGELOG.md
---
 pkgs/development/python-modules/pygit2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygit2/default.nix b/pkgs/development/python-modules/pygit2/default.nix
index 6df52a7943f4..7ac5478bc572 100644
--- a/pkgs/development/python-modules/pygit2/default.nix
+++ b/pkgs/development/python-modules/pygit2/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "pygit2";
-  version = "1.20.0";
+  version = "1.20.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-clNzVinCL/9BKnLEjCBLGcIG/an8sB5RET2WiRlMsc8=";
+    hash = "sha256-Nt/4TSN/K48YsLFG1ufD+Zp7zi2pjMQQOhQ4f1Mxn5U=";
   };
 
   preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
