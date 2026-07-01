From: "Holiu" <165534185+Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nicegui: 3.12.1 -> 3.14.0
Date: Wed, 01 Jul 2026 08:58:27 +0000
Message-ID: <537328.patch.1215aa8f7b01@nixpkgs.nixlore.dev>
In-Reply-To: <537328@nixpkgs.nixlore.dev>
References: <537328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537328/commits/1215aa8f7b01e69c8d28cdb6569bd5e2bca03843
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nicegui/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
index 8cfd2af16cd3..a8246b8646a1 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -47,14 +47,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nicegui";
-  version = "3.12.1";
+  version = "3.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zauberzeug";
     repo = "nicegui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pm8jUDdpRvPDVwHXHGwuqPogpE/HMS19uJ5beWch7TE=";
+    hash = "sha256-FSz+64H9iSc9gVGFQdBQS7Rbx6oQ5VK1zc7w0GjrRvg=";
   };
 
   pythonRelaxDeps = [
@@ -63,6 +63,8 @@ buildPythonPackage (finalAttrs: {
     "orjson"
     "python-multipart"
     "requests"
+    "aiohttp"
+    "starlette"
   ];
 
   build-system = [
