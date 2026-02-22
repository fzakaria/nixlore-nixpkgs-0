From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncer: add missing sniffio dependency
Date: Sun, 22 Feb 2026 11:37:09 +0000
Message-ID: <493003.patch.8d10a0c3b07b@nixpkgs.nixlore.dev>
In-Reply-To: <493003@nixpkgs.nixlore.dev>
References: <493003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493003/commits/8d10a0c3b07b84ad484527ed60d9504c1c9be40f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/asyncer/default.nix b/pkgs/development/python-modules/asyncer/default.nix
index bc019120de4c..e8c32a2c8952 100644
--- a/pkgs/development/python-modules/asyncer/default.nix
+++ b/pkgs/development/python-modules/asyncer/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pdm-backend,
   anyio,
+  sniffio,
   typing-extensions,
   pytestCheckHook,
 }:
@@ -24,6 +25,7 @@ buildPythonPackage rec {
 
   dependencies = [
     anyio
+    sniffio
     typing-extensions
   ];
 
