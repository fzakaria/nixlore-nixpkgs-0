From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.airgradient: 0.10.0 -> 0.11.0
Date: Wed, 11 Nov 2026 06:03:04 +0000
Message-ID: <586574.patch.90e0f3fa6fb9@nixpkgs.nixlore.dev>
In-Reply-To: <586574@nixpkgs.nixlore.dev>
References: <586574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586574/commits/90e0f3fa6fb9724cc0750bd8abd62d4f8f1fd94c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/airgradient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airgradient/default.nix b/pkgs/development/python-modules/airgradient/default.nix
index d89ba84820a0..5ab85e06cdb3 100644
--- a/pkgs/development/python-modules/airgradient/default.nix
+++ b/pkgs/development/python-modules/airgradient/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "airgradient";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Open-Air-Foundation";
     repo = "integration-home-assistant-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OlCCImVvoDqOA/LiSShCXwQACHw5Hmwc10BXaMz1DD8=";
+    hash = "sha256-3W4Uf/PXB6Lk3lOFKB/sU4vDC7OPxU0SbWkFIIEMCYg=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
