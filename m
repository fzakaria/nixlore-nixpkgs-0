From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openccu-data: 2026.9.0 -> 2026.9.1
Date: Thu, 02 Jul 2026 10:03:42 +0000
Message-ID: <537757.patch.353c0c7a1a78@nixpkgs.nixlore.dev>
In-Reply-To: <537757@nixpkgs.nixlore.dev>
References: <537757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537757/commits/353c0c7a1a788c831160ec5b29c5055e0e2b371f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openccu-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-data/default.nix b/pkgs/development/python-modules/openccu-data/default.nix
index 2a81cf9d3142..d404de57f5c4 100644
--- a/pkgs/development/python-modules/openccu-data/default.nix
+++ b/pkgs/development/python-modules/openccu-data/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-data";
-  version = "2026.9.0";
+  version = "2026.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "openccu-data";
     tag = finalAttrs.version;
-    hash = "sha256-B4vnPcceT7XkRWFNmqV0QN1DI6+q64XNI5XYgWEV354=";
+    hash = "sha256-GfGsPib4uPS3i5sZXikFxSQ2BnBQsQwYCfy2PgIIQ1s=";
   };
 
   build-system = [ setuptools ];
