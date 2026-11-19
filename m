From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.comfy-angle: 0.1.0 -> 0.1.1
Date: Thu, 19 Nov 2026 22:07:55 +0000
Message-ID: <590627.patch.52413f9257a5@nixpkgs.nixlore.dev>
In-Reply-To: <590627@nixpkgs.nixlore.dev>
References: <590627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590627/commits/52413f9257a5fd5bf9b93407f827916927fb333f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/comfy-angle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfy-angle/default.nix b/pkgs/development/python-modules/comfy-angle/default.nix
index 5ded931efd39..2c9cff9b45e4 100644
--- a/pkgs/development/python-modules/comfy-angle/default.nix
+++ b/pkgs/development/python-modules/comfy-angle/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "comfy-angle";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "comfy-angle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FnS2aQmPb5a3dO9m5McpO5Kfyy1aOaboc+oAtYqauQo=";
+    hash = "sha256-Zz6xA1DWeE+guONTnhcTc8hyR9d+QT2vEJvBJ9NLAcA=";
   };
 
   # Upstream wheels bundle ANGLE on macOS; on Linux the system libGL provides EGL
