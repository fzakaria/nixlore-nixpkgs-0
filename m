From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.alibabacloud-credentials: relax aiofiles
Date: Sat, 07 Mar 2026 10:31:57 +0000
Message-ID: <497512.patch.831e44d28a75@nixpkgs.nixlore.dev>
In-Reply-To: <497512@nixpkgs.nixlore.dev>
References: <497512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497512/commits/831e44d28a754b4d920d31ee54cdb2a2c1841a9c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-credentials/default.nix         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/alibabacloud-credentials/default.nix b/pkgs/development/python-modules/alibabacloud-credentials/default.nix
index b02b012391f8..8ca36ded04ec 100644
--- a/pkgs/development/python-modules/alibabacloud-credentials/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-credentials/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-gEKCgLS8+VRh1B0UkKIjYLi2fRgpvx6zj3T6vMaT8bM=";
   };
 
+  pythonRelaxDeps = [ "aiofiles" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
