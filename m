From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spdx-license-list: 3.28.0 -> 3.29.0
Date: Fri, 02 Oct 2026 05:16:18 +0000
Message-ID: <569299.patch.5245a8c1585e@nixpkgs.nixlore.dev>
In-Reply-To: <569299@nixpkgs.nixlore.dev>
References: <569299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569299/commits/5245a8c1585e75aa7def7da21ff66a274391fe87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spdx-license-list/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spdx-license-list/default.nix b/pkgs/development/python-modules/spdx-license-list/default.nix
index 6a7b914c3a70..83880d34b278 100644
--- a/pkgs/development/python-modules/spdx-license-list/default.nix
+++ b/pkgs/development/python-modules/spdx-license-list/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spdx-license-list";
-  version = "3.28.0";
+  version = "3.29.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
     owner = "JJMC89";
     repo = "spdx-license-list";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qzEWa2SY4XfW+DgAl6UNUItYWGJ/dJM6jZ/ZekoVgNc=";
+    hash = "sha256-mtNTT+kZJEdXyxEu/HkqoCMuDKiqOsv+pvaW4KMjg6M=";
   };
 
   build-system = [
