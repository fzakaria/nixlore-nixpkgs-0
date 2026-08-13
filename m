From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/98] python3Packages.datamodel-code-generator: 0.68.1 -> 0.71.0
Date: Thu, 13 Aug 2026 05:40:50 +0000
Message-ID: <552126.patch.1f433c15d7e0@nixpkgs.nixlore.dev>
In-Reply-To: <552126@nixpkgs.nixlore.dev>
References: <552126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552126/commits/1f433c15d7e03bd9b887a6dc9dbc65c7fd3f4f18
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest stable release, which rejects unsafe customBasePath values before generating Python imports.

https://redirect.github.com/koxudaxi/datamodel-code-generator/releases/tag/0.71.0

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit 2cd3018868fd4766b709b5b65c1c18adbf06076d)
---
 .../python-modules/datamodel-code-generator/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index f7d11b92ee19..e542fbc0acbb 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -36,14 +36,14 @@
 
 buildPythonPackage rec {
   pname = "datamodel-code-generator";
-  version = "0.68.1";
+  version = "0.71.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "koxudaxi";
     repo = "datamodel-code-generator";
     tag = version;
-    hash = "sha256-fYnI7S4FJ927qZXyAsWQzxhLTrcpscYqJunmcSt/gkk=";
+    hash = "sha256-0vh/iynZzmMzvdUXNScb+JWANdSrzPLT1qt+jyKleg4=";
   };
 
   pythonRelaxDeps = [
