From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.homematicip: 2.19.0 -> 2.19.1
Date: Sun, 25 Oct 2026 09:16:34 +0000
Message-ID: <578706.patch.0c3582cf1f78@nixpkgs.nixlore.dev>
In-Reply-To: <578706@nixpkgs.nixlore.dev>
References: <578706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578706/commits/0c3582cf1f78e4b00bdb1e7bbb56bfedb37aa8e6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hahn-th/homematicip-rest-api/compare/2.19.0...2.19.1

Changelog: https://github.com/hahn-th/homematicip-rest-api/releases/tag/2.19.1
---
 pkgs/development/python-modules/homematicip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/homematicip/default.nix b/pkgs/development/python-modules/homematicip/default.nix
index 74f07cf43eeb..62c56a836fac 100644
--- a/pkgs/development/python-modules/homematicip/default.nix
+++ b/pkgs/development/python-modules/homematicip/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "homematicip";
-  version = "2.19.0";
+  version = "2.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hahn-th";
     repo = "homematicip-rest-api";
     tag = finalAttrs.version;
-    hash = "sha256-YmyhPaQwEhndB2Oa17AeRnpJs8exZvf2hvWAPGFSqOk=";
+    hash = "sha256-7QpGiJ9OHlgKJY8WRTC7FlJoGz+LllP6YIqAWtBdHSE=";
   };
 
   build-system = [
