From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: 4.19.4 -> 4.20.1
Date: Wed, 02 Dec 2026 18:19:56 +0000
Message-ID: <596739.patch.24b7f9f57bb6@nixpkgs.nixlore.dev>
In-Reply-To: <596739@nixpkgs.nixlore.dev>
References: <596739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596739/commits/24b7f9f57bb645c1e254bfddc5495a0ee0119329
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitizen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 8d5180c74875..a16beea0b68a 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -12,14 +12,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "commitizen";
-  version = "4.19.4";
+  version = "4.20.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = "commitizen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8s9Z88zUdcrJttryfy1JsTwkd5PhWDcbgsZnKCQL4ok=";
+    hash = "sha256-1TY9XJ8rFucXYcZf5uIgH4hanO3AiaiWG3mZShNyC/c=";
   };
 
   postPatch = ''
