From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python313Packages.docling-serve: add docling-mcp
Date: Sun, 07 Sep 2025 19:38:16 +0000
Message-ID: <441022.patch.cff6d490bb7a@nixpkgs.nixlore.dev>
In-Reply-To: <441022@nixpkgs.nixlore.dev>
References: <441022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441022/commits/cff6d490bb7ac9e095834c3ac96ec480efb853d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-serve/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index 6d1074cfff11..bf3ebf1827c0 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -7,6 +7,7 @@
   # python dependencies
   docling,
   docling-jobkit,
+  docling-mcp,
   fastapi,
   httpx,
   pydantic-settings,
@@ -57,6 +58,7 @@ buildPythonPackage rec {
   dependencies = [
     docling
     (docling-jobkit.override { inherit withTesserocr withRapidocr; })
+    docling-mcp
     fastapi
     httpx
     pydantic-settings
