From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.particle: 1.1.0 -> 1.1.1
Date: Fri, 20 Nov 2026 01:43:34 +0000
Message-ID: <590701.patch.f86b64dfa746@nixpkgs.nixlore.dev>
In-Reply-To: <590701@nixpkgs.nixlore.dev>
References: <590701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590701/commits/f86b64dfa746b85dc03aabf33540bf33f379a228
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/particle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/particle/default.nix b/pkgs/development/python-modules/particle/default.nix
index 8f434aaa2260..2aa18c0389c2 100644
--- a/pkgs/development/python-modules/particle/default.nix
+++ b/pkgs/development/python-modules/particle/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "particle";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vVUWXeV1TgjXyRN9lrrc2lVA+PYBTeyWgMlrd4LmzSY=";
+    hash = "sha256-1xRWIZaduxGQsyeYNXwmlaO0taKDgLKQrZ79WVMNqSs=";
   };
 
   postPatch = ''
