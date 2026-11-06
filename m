From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyngrok: 9.1.0 -> 9.1.3
Date: Fri, 06 Nov 2026 13:24:21 +0000
Message-ID: <584010.patch.0fb3a0e58db8@nixpkgs.nixlore.dev>
In-Reply-To: <584010@nixpkgs.nixlore.dev>
References: <584010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584010/commits/0fb3a0e58db8a5f56e77b428bb23a6b69da80a8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyngrok/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyngrok/default.nix b/pkgs/development/python-modules/pyngrok/default.nix
index bcec6af5896d..44dc7e61dafb 100644
--- a/pkgs/development/python-modules/pyngrok/default.nix
+++ b/pkgs/development/python-modules/pyngrok/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyngrok";
-  version = "9.1.0";
+  version = "9.1.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-jZpSHT3ymtP0FSO+E/HvB5BZJgV2TYdgWTeqsg/2fao=";
+    hash = "sha256-SjT67m3l2dfWee8f+/sN+qqa24YA/oBMQxaqDdeD+0o=";
   };
 
   build-system = [ setuptools ];
