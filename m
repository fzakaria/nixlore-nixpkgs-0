From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.renderers: 0.2.0 -> 0.3.0
Date: Mon, 07 Dec 2026 22:22:55 +0000
Message-ID: <598977.patch.ac6f2dc18ed3@nixpkgs.nixlore.dev>
In-Reply-To: <598977@nixpkgs.nixlore.dev>
References: <598977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598977/commits/ac6f2dc18ed3d82e93dbf402029e1b3b780d2230
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/renderers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/renderers/default.nix b/pkgs/development/python-modules/renderers/default.nix
index 071bfe127a4d..3cdf3823e05d 100644
--- a/pkgs/development/python-modules/renderers/default.nix
+++ b/pkgs/development/python-modules/renderers/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "renderers";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PrimeIntellect-ai";
     repo = "renderers";
     tag = "renderers-v${finalAttrs.version}";
-    hash = "sha256-iA7eRCFtpiGN3OHVOOXTaEinFrOQS8meAXypPORPjy0=";
+    hash = "sha256-3SfxCx/v/ARwOdv2iXdf4RAND7UXPZ0xop9o8RGitmw=";
   };
 
   env = {
