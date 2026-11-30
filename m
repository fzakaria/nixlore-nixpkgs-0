From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: 5.52.0 -> 5.53.0
Date: Mon, 30 Nov 2026 08:48:33 +0000
Message-ID: <595468.patch.3f33fe983335@nixpkgs.nixlore.dev>
In-Reply-To: <595468@nixpkgs.nixlore.dev>
References: <595468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595468/commits/3f33fe983335400163aa27a0eaf5b04320a77168
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prowler-cloud/prowler/compare/5.52.0...5.53.0

Changelog: https://github.com/prowler-cloud/prowler/releases/tag/5.53.0
---
 pkgs/by-name/pr/prowler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index d0c94cd02e89..ca1ce05f6889 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "prowler";
-  version = "5.52.0";
+  version = "5.53.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "prowler";
     tag = finalAttrs.version;
-    hash = "sha256-nL4qnSgrlf238F4ZwycGkVMvH79TKX3MfJ3Sh3W6wuI=";
+    hash = "sha256-de7yCvuqW9gbOPutiCl5VAl0sBb9DmLYd4CwrGLgCLQ=";
   };
 
   postPatch = ''
