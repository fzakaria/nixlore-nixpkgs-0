From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-mcp: 8.4.3 -> 8.6.0
Date: Wed, 07 Oct 2026 16:44:21 +0000
Message-ID: <571414.patch.11da9a00c1f7@nixpkgs.nixlore.dev>
In-Reply-To: <571414@nixpkgs.nixlore.dev>
References: <571414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571414/commits/11da9a00c1f7bc345c021c3e9f8d52859a31ce32
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ha-mcp/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index da75c0ebfa23..020f274b1566 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -6,7 +6,9 @@
   cryptography,
   fastmcp,
   httpx,
+  httpx2,
   packaging,
+  psutil,
   pydantic,
   pydantic-monty,
   python-dotenv,
@@ -17,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-mcp";
-  version = "8.4.3";
+  version = "8.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "homeassistant-ai";
     repo = "ha-mcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VrgMLYi8ZBoAflEqM37pP0V8/ud0/OF3bK6OVPWSrbE=";
+    hash = "sha256-dS3Opv4DNl9a3FSnWk49pe+Ft05l0RoSoet9/gpYIAA=";
   };
 
   build-system = [
@@ -37,7 +39,9 @@ buildPythonPackage (finalAttrs: {
     cryptography
     fastmcp
     httpx
+    httpx2
     packaging
+    psutil
     pydantic
     pydantic-monty
     python-dotenv
