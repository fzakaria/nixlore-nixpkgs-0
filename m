From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.5.36 -> 2.5.38
Date: Wed, 09 Dec 2026 12:39:00 +0000
Message-ID: <599811.patch.14138e367fd3@nixpkgs.nixlore.dev>
In-Reply-To: <599811@nixpkgs.nixlore.dev>
References: <599811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599811/commits/14138e367fd320cb7de0d158666d2b827f605b62
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.5.36...2.5.38

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.38
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 9327051acd27..0e5c3085434e 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.36";
+  version = "2.5.38";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-vxLy9UG2VZNGPVRju4A2q3J41XuhzyZ1RHimrpDClDs=";
+    hash = "sha256-52o49Y0jI5mgUzRG73c3LLQ0CBuaJ0GLSapK5ykZleM=";
   };
 
   build-system = [
