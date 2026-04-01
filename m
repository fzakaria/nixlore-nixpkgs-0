From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinytag: 2.2.0 -> 2.2.1
Date: Wed, 01 Apr 2026 00:34:27 +0000
Message-ID: <505503.patch.1ff1f4c21af0@nixpkgs.nixlore.dev>
In-Reply-To: <505503@nixpkgs.nixlore.dev>
References: <505503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505503/commits/1ff1f4c21af06f6f238cef70ccd77e791de706cb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37e849af60195e8c9c1f8f12cba0882154803a20)
---
 pkgs/development/python-modules/tinytag/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tinytag/default.nix b/pkgs/development/python-modules/tinytag/default.nix
index 884525ffb10d..c19f65156f76 100644
--- a/pkgs/development/python-modules/tinytag/default.nix
+++ b/pkgs/development/python-modules/tinytag/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "tinytag";
-  version = "2.1.2";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tinytag";
     repo = "tinytag";
-    tag = version;
-    hash = "sha256-DyjFIaC7FwU5pvRfQgpBCc76dps287rcQ7mxggOZjdw=";
+    tag = finalAttrs.version;
+    hash = "sha256-WrUpP2ItXUYsX5IB5K0YmG/N2mbAeaso6i0uUXkWHlY=";
   };
 
   build-system = [
