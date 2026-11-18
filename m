From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: 5.49.0 -> 5.50.0
Date: Wed, 18 Nov 2026 09:23:54 +0000
Message-ID: <589839.patch.cc3742daf18a@nixpkgs.nixlore.dev>
In-Reply-To: <589839@nixpkgs.nixlore.dev>
References: <589839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589839/commits/cc3742daf18ab2c502664b6c9b2da0d5089da00b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prowler-cloud/prowler/compare/5.49.0...5.50.0

Changelog: https://github.com/prowler-cloud/prowler/releases/tag/5.50.0
---
 pkgs/by-name/pr/prowler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index 57c2a4fd332b..bb8b30d837c9 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "prowler";
-  version = "5.49.0";
+  version = "5.50.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "prowler";
     tag = finalAttrs.version;
-    hash = "sha256-meAHj1jBGPlYSOVSJB3ZRW8eQoBdTehAiBouQUDAH4g=";
+    hash = "sha256-Tfeuy+jinYYxFgNwAuanq6OpiRZdSzavAjWo24UPKJ8=";
   };
 
   postPatch = ''
