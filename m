From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-openpyxl: 3.1.5.20260807 -> 3.1.5.20260827
Date: Fri, 28 Aug 2026 09:09:39 +0000
Message-ID: <557317.patch.0899c82ed12c@nixpkgs.nixlore.dev>
In-Reply-To: <557317@nixpkgs.nixlore.dev>
References: <557317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557317/commits/0899c82ed12c80b2f9259b657497da25669e05fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-openpyxl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-openpyxl/default.nix b/pkgs/development/python-modules/types-openpyxl/default.nix
index c528c5381ef7..ae3e5c196c73 100644
--- a/pkgs/development/python-modules/types-openpyxl/default.nix
+++ b/pkgs/development/python-modules/types-openpyxl/default.nix
@@ -6,14 +6,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "types-openpyxl";
-  version = "3.1.5.20260807";
+  version = "3.1.5.20260827";
 
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_openpyxl";
     inherit (finalAttrs) version;
-    hash = "sha256-GgpCsSX4Aj066DzAV+N50wGof0XmC2FgkXgk/vKKsBU=";
+    hash = "sha256-votgX7mc/X1fVXbUpQjo7ES+LdFbhRV8VZCA3mOEvjQ=";
   };
 
   build-system = [ setuptools ];
