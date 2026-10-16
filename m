From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywiim: 2.3.9 -> 2.3.11
Date: Fri, 16 Oct 2026 15:37:23 +0000
Message-ID: <574880.patch.97a50b2896b2@nixpkgs.nixlore.dev>
In-Reply-To: <574880@nixpkgs.nixlore.dev>
References: <574880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574880/commits/97a50b2896b224e3536cc54bbfa8e055a3f00137
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywiim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywiim/default.nix b/pkgs/development/python-modules/pywiim/default.nix
index 095f370e7cef..0fef03a2768e 100644
--- a/pkgs/development/python-modules/pywiim/default.nix
+++ b/pkgs/development/python-modules/pywiim/default.nix
@@ -23,14 +23,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pywiim";
-  version = "2.3.9";
+  version = "2.3.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mjcumming";
     repo = "pywiim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q7kVJjt7e1PCTdlzjhp+c6lUujEQCaOnzK18G3pOWr8=";
+    hash = "sha256-r/YTr3bVUJTFzHSE2+t848+mmM1ceEaS5GE6QDuZ4OI=";
   };
 
   build-system = [
