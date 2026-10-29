From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openstacksdk: 4.21.0 -> 4.22.0
Date: Thu, 29 Oct 2026 00:10:38 +0000
Message-ID: <580309.patch.33c668a4082e@nixpkgs.nixlore.dev>
In-Reply-To: <580309@nixpkgs.nixlore.dev>
References: <580309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580309/commits/33c668a4082e063a47b7424ac1d8f33db4bfaf0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openstacksdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
index 3d67d0ac2b60..9540a17371ca 100644
--- a/pkgs/development/python-modules/openstacksdk/default.nix
+++ b/pkgs/development/python-modules/openstacksdk/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openstacksdk";
-  version = "4.21.0";
+  version = "4.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "openstacksdk";
     tag = finalAttrs.version;
-    hash = "sha256-xpA7+KzFxKop2a+L/UTqqAXXcQ7ejsXq94yePWjIIls=";
+    hash = "sha256-REpwrtiCf91OZlkmuvLs9SDyqD7MaSzRU87vJBdm5Zs=";
   };
 
   patches = [
