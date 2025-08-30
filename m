From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.holoviews: 1.23.1 -> 1.24.0a2
Date: Sat, 30 Aug 2025 10:10:39 +0000
Message-ID: <438569.patch.36da2e3d451d@nixpkgs.nixlore.dev>
In-Reply-To: <438569@nixpkgs.nixlore.dev>
References: <438569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438569/commits/36da2e3d451d60a4334b5c368f53882cee9e0ca9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/holoviews/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
index 3d64f204617b..1df8f57d72ad 100644
--- a/pkgs/development/python-modules/holoviews/default.nix
+++ b/pkgs/development/python-modules/holoviews/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "holoviews";
-  version = "1.23.1";
+  version = "1.24.0a2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "holoviz";
     repo = "holoviews";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+s7AzER7ipiqjiZL9vmno16MmhSK8Sz9LYLQ2cxNM6Y=";
+    hash = "sha256-9/mzYQDw5hO2Zz5d57Ii9MZtg8hG2k8ddAq7grAHhq8=";
   };
 
   postPatch = ''
