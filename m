From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonconversion: 1.2.1 -> 2.0.1
Date: Sun, 29 Nov 2026 01:49:17 +0000
Message-ID: <594836.patch.3d6d7e933385@nixpkgs.nixlore.dev>
In-Reply-To: <594836@nixpkgs.nixlore.dev>
References: <594836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594836/commits/3d6d7e933385b6c051e8f1a55f5b28badb540c16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonconversion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonconversion/default.nix b/pkgs/development/python-modules/jsonconversion/default.nix
index be1040d97b23..33af374950ee 100644
--- a/pkgs/development/python-modules/jsonconversion/default.nix
+++ b/pkgs/development/python-modules/jsonconversion/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "jsonconversion";
-  version = "1.2.1";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DLR-RM";
     repo = "python-jsonconversion";
     tag = version;
-    hash = "sha256-yWRpILAkwCvgh5bMiN9/XmS6U9zIQdDS8KVeTYxzDDw=";
+    hash = "sha256-LEWMJBMK5TWk9vyvRpUiY9erGBtLJbdGGEsvXQdfF/E=";
   };
 
   build-system = [ pdm-backend ];
