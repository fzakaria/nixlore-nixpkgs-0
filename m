From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsbeautifier: 1.15.4 -> 2.0.3
Date: Sun, 19 Jul 2026 12:36:53 +0000
Message-ID: <543500.patch.42e2e5bb8487@nixpkgs.nixlore.dev>
In-Reply-To: <543500@nixpkgs.nixlore.dev>
References: <543500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543500/commits/42e2e5bb84878ca11d6f7632ac5926d7e5572b9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsbeautifier/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsbeautifier/default.nix b/pkgs/development/python-modules/jsbeautifier/default.nix
index ea43e25bc41a..82797913c1be 100644
--- a/pkgs/development/python-modules/jsbeautifier/default.nix
+++ b/pkgs/development/python-modules/jsbeautifier/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jsbeautifier";
-  version = "1.15.4";
+  version = "2.0.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-W7GNnvuTMdglc1+8U2DujxqsXlJ4AEKAOUOqf4VPdZI=";
+    hash = "sha256-lXnU6duqADg/Pv3/TJjIFAu4W6MZOY6Ll82ronq9a6M=";
   };
 
   build-system = [ setuptools ];
