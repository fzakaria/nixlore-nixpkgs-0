From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openrgb-python: 0.3.7 -> 0.3.8
Date: Tue, 13 Oct 2026 12:26:01 +0000
Message-ID: <573578.patch.56ea690fc311@nixpkgs.nixlore.dev>
In-Reply-To: <573578@nixpkgs.nixlore.dev>
References: <573578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573578/commits/56ea690fc311c8c3eaf723399742959089ded7ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openrgb-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openrgb-python/default.nix b/pkgs/development/python-modules/openrgb-python/default.nix
index 1c8d731f9ef2..e0d835b490a0 100644
--- a/pkgs/development/python-modules/openrgb-python/default.nix
+++ b/pkgs/development/python-modules/openrgb-python/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openrgb-python";
-  version = "0.3.7";
+  version = "0.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jath03";
     repo = "openrgb-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xvx0gl0kPC1/yJrSO9STPEPxw5lRlV8sLNwCUsvIGvI=";
+    hash = "sha256-AncGoP4M++lkjGUw+3wGx2bGajqeCPB7hZWf0dAcCSE=";
   };
 
   build-system = [ setuptools ];
