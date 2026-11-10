From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioairzone: 1.0.5 -> 1.1.2
Date: Tue, 10 Nov 2026 08:48:02 +0000
Message-ID: <586003.patch.8c896e28f976@nixpkgs.nixlore.dev>
In-Reply-To: <586003@nixpkgs.nixlore.dev>
References: <586003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586003/commits/8c896e28f9762f1249dcc6a6d4637a6c3351eaf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioairzone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioairzone/default.nix b/pkgs/development/python-modules/aioairzone/default.nix
index 4e09dd5e750f..99c0027d3509 100644
--- a/pkgs/development/python-modules/aioairzone/default.nix
+++ b/pkgs/development/python-modules/aioairzone/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioairzone";
-  version = "1.0.5";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Noltari";
     repo = "aioairzone";
     tag = finalAttrs.version;
-    hash = "sha256-mYCArILj+B4eXdmK8hPAQP2/QYwDoZcYGGhy3p+VABQ=";
+    hash = "sha256-AcG/9VxeG8I5GRKfzHquV/5z5sX+nTB8pv3N1aDWtYw=";
   };
 
   build-system = [ setuptools ];
