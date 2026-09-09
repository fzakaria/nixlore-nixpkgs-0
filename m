From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nitypes: 1.1.0 -> 1.1.0.dev3
Date: Wed, 09 Sep 2026 12:54:57 +0000
Message-ID: <561598.patch.648179c5ec9d@nixpkgs.nixlore.dev>
In-Reply-To: <561598@nixpkgs.nixlore.dev>
References: <561598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561598/commits/648179c5ec9d8f42598a85f43e6002cc6b039334
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nitypes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nitypes/default.nix b/pkgs/development/python-modules/nitypes/default.nix
index 50354c10b3c2..d994871e1956 100644
--- a/pkgs/development/python-modules/nitypes/default.nix
+++ b/pkgs/development/python-modules/nitypes/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nitypes";
-  version = "1.1.0";
+  version = "1.1.0.dev3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ni";
     repo = "nitypes-python";
     tag = finalAttrs.version;
-    hash = "sha256-gUHu5Bp9qJGX3gTRVmE5J/86zpcSrlypKBkan9LZY2s=";
+    hash = "sha256-kUSSLOHwZR0eDwQ9UhaKGOFvwh7CHY6l6nHu0MxtJwY=";
   };
 
   build-system = [
