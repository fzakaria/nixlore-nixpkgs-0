From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkov: 3.4.11 -> 3.4.14
Date: Thu, 03 Dec 2026 08:12:38 +0000
Message-ID: <596963.patch.9c5c19b41037@nixpkgs.nixlore.dev>
In-Reply-To: <596963@nixpkgs.nixlore.dev>
References: <596963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596963/commits/9c5c19b41037a7153e868dc36bece5426f6a63e2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/3.4.11...3.4.14

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.4.14
---
 pkgs/by-name/ch/checkov/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
index 9dd46b2616fe..8ab383804647 100644
--- a/pkgs/by-name/ch/checkov/package.nix
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "checkov";
-  version = "3.4.11";
+  version = "3.4.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     tag = finalAttrs.version;
-    hash = "sha256-B/JSIDbHxGlYiP3u4PjAhRLW98mgxYy/h3L8AIXpVg4=";
+    hash = "sha256-epOQaldx8l396GQkXPzuYY75aqxS8CrztS/hNMcMPEA=";
   };
 
   pythonRelaxDeps = [
