From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scaleway: 2.13.0 -> 2.14.0
Date: Sat, 05 Dec 2026 12:03:25 +0000
Message-ID: <597905.patch.7a119ece1aff@nixpkgs.nixlore.dev>
In-Reply-To: <597905@nixpkgs.nixlore.dev>
References: <597905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597905/commits/7a119ece1aff91ccf1216b16d70f50ac8876c89f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scaleway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scaleway/default.nix b/pkgs/development/python-modules/scaleway/default.nix
index 53eb0e1129b0..0d0aae064efa 100644
--- a/pkgs/development/python-modules/scaleway/default.nix
+++ b/pkgs/development/python-modules/scaleway/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scaleway";
-  version = "2.13.0";
+  version = "2.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scaleway";
     repo = "scaleway-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-M4M+y3GTHMXzOlwFxbJgEX3CDiQ3xQ2mLXkSxQLThK8=";
+    hash = "sha256-1hgAlQz23TyZdecb+2amOe3Vo4Eo8r212pjBs8BL6Fs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
