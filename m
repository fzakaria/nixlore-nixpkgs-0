From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioamazondevices: 13.3.2 -> 13.4.0
Date: Sat, 11 Apr 2026 15:33:05 +0000
Message-ID: <509004.patch.a0b69be38008@nixpkgs.nixlore.dev>
In-Reply-To: <509004@nixpkgs.nixlore.dev>
References: <509004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509004/commits/a0b69be38008fd311e406ee217b536c829cb18e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioamazondevices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioamazondevices/default.nix b/pkgs/development/python-modules/aioamazondevices/default.nix
index a5402907cce8..eeedb0c76eee 100644
--- a/pkgs/development/python-modules/aioamazondevices/default.nix
+++ b/pkgs/development/python-modules/aioamazondevices/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "aioamazondevices";
-  version = "13.3.2";
+  version = "13.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aioamazondevices";
     tag = "v${version}";
-    hash = "sha256-DaQbcWnE/Ij8NpBJ7d0YjWQwKn+mxNw4P4RPT0Lmfs8=";
+    hash = "sha256-lcpglJeniqKQe3aPzS/Lj3hd7wfaPadN/3loH9idWM4=";
   };
 
   build-system = [ poetry-core ];
