From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.comfy-angle: 0.1.0 -> 0.1.1
Date: Sun, 23 Aug 2026 09:07:25 +0000
Message-ID: <555685.patch.8ceee283f444@nixpkgs.nixlore.dev>
In-Reply-To: <555685@nixpkgs.nixlore.dev>
References: <555685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555685/commits/8ceee283f4443cb19e7433a8727815631b9b3d5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/comfy-angle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfy-angle/default.nix b/pkgs/development/python-modules/comfy-angle/default.nix
index 021a0137d30e..fe52d4372a20 100644
--- a/pkgs/development/python-modules/comfy-angle/default.nix
+++ b/pkgs/development/python-modules/comfy-angle/default.nix
@@ -10,14 +10,14 @@
 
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
 
   postPatch = ''
