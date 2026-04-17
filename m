From: "puzzlewolf" <nixos@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strictdoc: 0.18.1 -> 0.19.0
Date: Fri, 17 Apr 2026 09:41:54 +0000
Message-ID: <510836.patch.1ca1e974ea4a@nixpkgs.nixlore.dev>
In-Reply-To: <510836@nixpkgs.nixlore.dev>
References: <510836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510836/commits/1ca1e974ea4ae3b0cc92c9f4d911ee2e8375db47
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strictdoc/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/strictdoc/package.nix b/pkgs/by-name/st/strictdoc/package.nix
index fb6036920c6b..ba4e634bc9f0 100644
--- a/pkgs/by-name/st/strictdoc/package.nix
+++ b/pkgs/by-name/st/strictdoc/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "strictdoc";
-  version = "0.18.1";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "strictdoc";
     tag = finalAttrs.version;
-    hash = "sha256-pfKEPdEYCW8pMOD5DH9oNVK1ypQKfFMUOXryte+JdCs=";
+    hash = "sha256-UkXVn1GVWBBhjFaRvkVk+E9mug3i2k7SQk+7JVA8KSo=";
   };
 
   build-system = [
@@ -31,6 +31,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     jinja2
     lark
     lxml
+    markdown-it-py
     openpyxl
     orjson
     pandas
