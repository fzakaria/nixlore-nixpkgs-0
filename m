From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: 5.50.0 -> 5.51.0
Date: Sat, 21 Nov 2026 18:01:34 +0000
Message-ID: <591393.patch.7c3e7ef3d9a4@nixpkgs.nixlore.dev>
In-Reply-To: <591393@nixpkgs.nixlore.dev>
References: <591393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591393/commits/7c3e7ef3d9a40b4eddba31cf9903ed12d1a22526
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prowler-cloud/prowler/compare/5.50.0...5.51.0

Changelog: https://github.com/prowler-cloud/prowler/releases/tag/5.51.0
---
 pkgs/by-name/pr/prowler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index bb8b30d837c9..c949d62651a2 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "prowler";
-  version = "5.50.0";
+  version = "5.51.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "prowler";
     tag = finalAttrs.version;
-    hash = "sha256-Tfeuy+jinYYxFgNwAuanq6OpiRZdSzavAjWo24UPKJ8=";
+    hash = "sha256-NLhsL5DuO/pHxfWlp7phNP5XHQ80O7OyiwLA6GpWcj8=";
   };
 
   postPatch = ''
