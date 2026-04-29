From: "Renato Garcia" <fgarcia.renato@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.icecream: 2.1.10 -> 2.2.0
Date: Wed, 29 Apr 2026 19:00:42 +0000
Message-ID: <514816.patch.b4b4b4516f64@nixpkgs.nixlore.dev>
In-Reply-To: <514816@nixpkgs.nixlore.dev>
References: <514816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514816/commits/b4b4b4516f640122895d89e44d8d0aa22499b6d8
X-GitHub-Login: renatoGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icecream/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/icecream/default.nix b/pkgs/development/python-modules/icecream/default.nix
index e232eedd65c3..6ef3825e89b4 100644
--- a/pkgs/development/python-modules/icecream/default.nix
+++ b/pkgs/development/python-modules/icecream/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "icecream";
-  version = "2.1.10";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gruns";
     repo = "icecream";
     tag = "v${version}";
-    hash = "sha256-5PFl+DIsWGbh2VR+xW/L9fYBF0VCo1B10b+mzsq85As=";
+    hash = "sha256-8y109lTvZS50sBNzsgxxyIDf5w3gAou7RK1NxiGIziQ=";
   };
 
   build-system = [ setuptools ];
