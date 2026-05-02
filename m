From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offat: relax openapi-spec-validator
Date: Sat, 02 May 2026 09:13:24 +0000
Message-ID: <515796.patch.f5da79e88556@nixpkgs.nixlore.dev>
In-Reply-To: <515796@nixpkgs.nixlore.dev>
References: <515796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515796/commits/f5da79e88556a9fef3d5f1a5ead7ac7121fea328
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/offat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/of/offat/package.nix b/pkgs/by-name/of/offat/package.nix
index 20eadf422de8..fa54cdcc3472 100644
--- a/pkgs/by-name/of/offat/package.nix
+++ b/pkgs/by-name/of/offat/package.nix
@@ -19,6 +19,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/src";
 
   pythonRelaxDeps = [
+    "openapi-spec-validator"
     "rich"
     "setuptools"
     "tenacity"
