From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: 5.51.0 -> 5.52.0
Date: Wed, 25 Nov 2026 11:37:31 +0000
Message-ID: <593011.patch.bcfe1b2de1bd@nixpkgs.nixlore.dev>
In-Reply-To: <593011@nixpkgs.nixlore.dev>
References: <593011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593011/commits/bcfe1b2de1bdec4c763919115d75b14debc281d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prowler-cloud/prowler/compare/5.51.0...5.52.0

Changelog: https://github.com/prowler-cloud/prowler/releases/tag/5.52.0
---
 pkgs/by-name/pr/prowler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index c949d62651a2..d0c94cd02e89 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "prowler";
-  version = "5.51.0";
+  version = "5.52.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "prowler";
     tag = finalAttrs.version;
-    hash = "sha256-NLhsL5DuO/pHxfWlp7phNP5XHQ80O7OyiwLA6GpWcj8=";
+    hash = "sha256-nL4qnSgrlf238F4ZwycGkVMvH79TKX3MfJ3Sh3W6wuI=";
   };
 
   postPatch = ''
