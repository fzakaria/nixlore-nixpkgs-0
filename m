From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python313Packages.google-cloud-storage: 3.12.0 -> 3.17.1
Date: Sun, 18 Oct 2026 23:12:25 +0000
Message-ID: <575783.patch.fbc0e4d27a4e@nixpkgs.nixlore.dev>
In-Reply-To: <575783@nixpkgs.nixlore.dev>
References: <575783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575783/commits/fbc0e4d27a4e2b787c0704dd25773dd8b8d24fb5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-storage/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-storage/default.nix b/pkgs/development/python-modules/google-cloud-storage/default.nix
index 04ea80b40c3a..c6adfa5a2e35 100644
--- a/pkgs/development/python-modules/google-cloud-storage/default.nix
+++ b/pkgs/development/python-modules/google-cloud-storage/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-storage";
-  version = "3.12.0";
+  version = "3.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-storage-v${version}";
-    hash = "sha256-4rmrRvYW9FOpvYY4a+vbDzQRcLXfFHGSCnv7yL6S1FM=";
+    hash = "sha256-VUlbpL1viPi+y/CPsB93yED6RFN13AhC4Knnvtjpceo=";
   };
 
   sourceRoot = "${src.name}/packages/google-cloud-storage";
