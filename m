From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylzma: 0.6.0 -> 0.6.1
Date: Fri, 27 Feb 2026 08:19:42 +0000
Message-ID: <494630.patch.0d14bcce8a9b@nixpkgs.nixlore.dev>
In-Reply-To: <494630@nixpkgs.nixlore.dev>
References: <494630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494630/commits/0d14bcce8a9b6be47556ae62727ada9fd84310d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylzma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylzma/default.nix b/pkgs/development/python-modules/pylzma/default.nix
index ea51c525b73d..94dc16191251 100644
--- a/pkgs/development/python-modules/pylzma/default.nix
+++ b/pkgs/development/python-modules/pylzma/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylzma";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   # This vendors an old LZMA SDK
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   # xz, and uefi-firmware-parser also does this
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-OwCniSKNBaBvqZXNK0H/SpZXhKoZSKBthLPKa4cwQfA=";
+    hash = "sha256-qxzcUVFHnAZ0BEhn6OznXSUxVSceCpcC98sHa6aQ8p0=";
   };
 
   build-system = [ setuptools ];
