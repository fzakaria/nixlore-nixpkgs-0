From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-firestore: 2.31.0 -> 2.34.1
Date: Tue, 13 Oct 2026 01:05:56 +0000
Message-ID: <573431.patch.1ae2cdb7227a@nixpkgs.nixlore.dev>
In-Reply-To: <573431@nixpkgs.nixlore.dev>
References: <573431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573431/commits/1ae2cdb7227a2c8dffb8412f53ab7270699cfdae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-firestore/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-firestore/default.nix b/pkgs/development/python-modules/google-cloud-firestore/default.nix
index 53f1ab1fbe55..8df7e12ca120 100644
--- a/pkgs/development/python-modules/google-cloud-firestore/default.nix
+++ b/pkgs/development/python-modules/google-cloud-firestore/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-firestore";
-  version = "2.31.0";
+  version = "2.34.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-firestore-v${finalAttrs.version}";
-    hash = "sha256-kDtGHIc6UDqBomO39ZEe6fF/eZ/Ved9/0bvykVvcvag=";
+    hash = "sha256-3mW9h+eIJbSqhWM/AHeGb+AKK2SH+rNXU/JKDmkXlWc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-firestore";
