From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: 5.53.0 -> 5.54.0
Date: Sun, 06 Dec 2026 23:57:48 +0000
Message-ID: <598513.patch.0d8970a936f5@nixpkgs.nixlore.dev>
In-Reply-To: <598513@nixpkgs.nixlore.dev>
References: <598513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598513/commits/0d8970a936f57491ee421135bd1fa4f0433e946d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prowler-cloud/prowler/compare/5.53.0...5.54.0

Changelog: https://github.com/prowler-cloud/prowler/releases/tag/5.54.0
---
 pkgs/by-name/pr/prowler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index ca1ce05f6889..60b824b52dba 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "prowler";
-  version = "5.53.0";
+  version = "5.54.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "prowler";
     tag = finalAttrs.version;
-    hash = "sha256-de7yCvuqW9gbOPutiCl5VAl0sBb9DmLYd4CwrGLgCLQ=";
+    hash = "sha256-GnsSHuEDmrKk8tkW5YVo1et6MrziOQGaCRA/SA/sc7E=";
   };
 
   postPatch = ''
