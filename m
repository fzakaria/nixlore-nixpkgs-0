From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.json-stream: 2.5.1 -> 2.5.2
Date: Thu, 12 Nov 2026 21:42:46 +0000
Message-ID: <587390.patch.84559688a4cf@nixpkgs.nixlore.dev>
In-Reply-To: <587390@nixpkgs.nixlore.dev>
References: <587390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587390/commits/84559688a4cf883fbc140d3b1031a498ee88a8a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/json-stream/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/json-stream/default.nix b/pkgs/development/python-modules/json-stream/default.nix
index ef4a59e68ad9..e8f106b32a38 100644
--- a/pkgs/development/python-modules/json-stream/default.nix
+++ b/pkgs/development/python-modules/json-stream/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "json-stream";
-  version = "2.5.1";
+  version = "2.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "daggaz";
     repo = "json-stream";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fQuTvd2Kizy8icYoewvJJVDc7FXuXRQkwJfOCka3Eo4=";
+    hash = "sha256-u3QZmLIZAYzO1NYQnZHxyqnslMayfK6xzT4vXQCymag=";
   };
 
   build-system = [ setuptools ];
