From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomisc: 18.0.40 -> 18.0.47
Date: Thu, 26 Nov 2026 08:33:17 +0000
Message-ID: <593492.patch.08e5e063d38d@nixpkgs.nixlore.dev>
In-Reply-To: <593492@nixpkgs.nixlore.dev>
References: <593492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593492/commits/08e5e063d38d06b213875f6bd7155857d4a31b55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomisc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomisc/default.nix b/pkgs/development/python-modules/aiomisc/default.nix
index 26ebe40a854f..43d8bdbda0a6 100644
--- a/pkgs/development/python-modules/aiomisc/default.nix
+++ b/pkgs/development/python-modules/aiomisc/default.nix
@@ -22,12 +22,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiomisc";
-  version = "18.0.40";
+  version = "18.0.47";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-zl8yIP30LuVUoczax9ZaTKm/kH5TmJSYWNwSNkVV47A=";
+    hash = "sha256-LTStCQeXxaO+yr6KgGj8/FiI7VPckONJN7ysEDhIaVk=";
   };
 
   build-system = [
