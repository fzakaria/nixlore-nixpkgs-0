From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keras: 3.14.0 -> 3.14.1
Date: Mon, 11 May 2026 23:36:08 +0000
Message-ID: <519196.patch.50162d94bb09@nixpkgs.nixlore.dev>
In-Reply-To: <519196@nixpkgs.nixlore.dev>
References: <519196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519196/commits/50162d94bb0990dd386d1ac98862a2ad635cd9ee
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/keras-team/keras/compare/v3.14.0...v3.14.1

Changelog: https://github.com/keras-team/keras/releases/tag/v3.14.1
---
 pkgs/development/python-modules/keras/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index caec623e5d16..111d658ee05c 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -37,14 +37,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "keras";
-  version = "3.14.0";
+  version = "3.14.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "keras-team";
     repo = "keras";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EMwqo+0mIwjDY3wKW4idiAczSSPIGjTRNIYlqPDwd+w=";
+    hash = "sha256-BaSD21mj7rPV53qFCOxGjGMm+rVzmfCooqcLcvQZa1U=";
   };
 
   build-system = [
