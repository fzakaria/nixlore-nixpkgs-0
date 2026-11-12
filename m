From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smart-open: 8.0.1 -> 9.0.3
Date: Thu, 12 Nov 2026 03:52:05 +0000
Message-ID: <587011.patch.c8fd251d521e@nixpkgs.nixlore.dev>
In-Reply-To: <587011@nixpkgs.nixlore.dev>
References: <587011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587011/commits/c8fd251d521e8b659632f773ab790cf08c5e5e25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smart-open/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smart-open/default.nix b/pkgs/development/python-modules/smart-open/default.nix
index 9f48e401539e..4fa269331c47 100644
--- a/pkgs/development/python-modules/smart-open/default.nix
+++ b/pkgs/development/python-modules/smart-open/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "smart-open";
-  version = "8.0.1";
+  version = "9.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "piskvorky";
     repo = "smart_open";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qr2GzmRDCCvR6Q/msSC8F2i8EDYmCIuQP8f593aIisI=";
+    hash = "sha256-aKXinZFw3tr4VXK/f9iPPa8N6WE4rr13GCw17rVAu0o=";
   };
 
   build-system = [
