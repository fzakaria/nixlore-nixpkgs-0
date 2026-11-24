From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smart-open: 9.0.3 -> 10.0.2
Date: Tue, 24 Nov 2026 13:59:48 +0000
Message-ID: <592581.patch.3dfcc53be112@nixpkgs.nixlore.dev>
In-Reply-To: <592581@nixpkgs.nixlore.dev>
References: <592581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592581/commits/3dfcc53be112184b99f14d3cea5179b40df59fd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smart-open/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smart-open/default.nix b/pkgs/development/python-modules/smart-open/default.nix
index 4fa269331c47..3c663aa0d354 100644
--- a/pkgs/development/python-modules/smart-open/default.nix
+++ b/pkgs/development/python-modules/smart-open/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "smart-open";
-  version = "9.0.3";
+  version = "10.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "piskvorky";
     repo = "smart_open";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aKXinZFw3tr4VXK/f9iPPa8N6WE4rr13GCw17rVAu0o=";
+    hash = "sha256-9fVV+WFnhzdm0Gx4vMVMDZ70lEisUtnB03QGx/qFBrI=";
   };
 
   build-system = [
